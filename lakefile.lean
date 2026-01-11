import Lake
open Lake DSL

package «lean_survey» where
  -- add package configuration options here

lean_lib «LeanSurvey» where
  -- add library configuration options here

@[default_target]
lean_exe «lean_survey» where
  root := `Main
