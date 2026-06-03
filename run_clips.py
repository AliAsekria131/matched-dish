import clips

class ClipsInferenceEngine:
    def __init__(self):
        self.env = clips.Environment()
        self.env.load("knowledge_base.clp")
        self.env.reset()
    
    def suggest(self, season, preference):
        self.env.assert_string(f'(preference (season {season}) (type {preference}))')
        self.env.run()
        
        dishes = []
        for fact in self.env.facts():
            if fact.template.name == "matched-dish":
                dishes.append({
                    "id": fact["id"],
                    "name": fact["name"],
                    "description": fact["description"]
                })
        
        self.env.reset()
        return dishes

if __name__ == "__main__":
    engine = ClipsInferenceEngine()
    result = engine.suggest("صيف", "خفيف")
    for dish in result:
        print(dish["name"])