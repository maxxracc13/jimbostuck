local atlas_key = "js_Deck0" -- Format: PREFIX_KEY
-- See end of file for notes
local atlas_path = "hsDeck.png" -- Filename for the image in the asset folder
local atlas_path_hc = "hsDeck_alpha.png" -- Filename for the high-contrast version of the texture, if existing

local suits = {"hearts", "clubs", "diamonds", "spades"} -- Which suits to replace
local ranks = {"2", "3", "4", "5", "6", "7", "8", "9", "10", "Jack", "Queen", "King", "Ace"} -- Which ranks to replace
local display = {"Jack", "Queen", "King", "Ace"} -- Which ranks to display

local description = "Homestuck Kids" -- English-language description, also used as default

AltTexture({ -- Jokers
  key = 'jojers', -- the key of the texture
  set = 'Joker', -- define the object type that you are retexturing
  path = 'hsJokers.png', -- the filename of your spritesheet, saved in assets/1x AND assets/2x
  loc_txt = {
	name = 'Jokers',
  },
  keys = {
	'j_invisible',
	'j_greedy_joker',
	'j_lusty_joker',
	'j_wrathful_joker',
	'j_gluttenous_joker',
	'j_egg',
	'j_drivers_license',
  'j_idol',
  'j_oops',
  'j_scary_face',
  'j_stencil',
  'j_gros_michel',
  'j_cavendish',
  'j_rough_gem',
  'j_bloodstone',
  'j_onyx_agate',
  'j_arrowhead',
	'j_caino',
	'j_triboulet',
	'j_yorick',
	'j_chicot',
	'j_perkeo'
  },
  original_sheet = true,
  localization = true
})

AltTexture({ -- Jokers
  key = 'spectrals', -- the key of the texture
  set = 'Spectral', -- define the object type that you are retexturing
  path = 'hsTarots.png', -- the filename of your spritesheet, saved in assets/1x AND assets/2x
  loc_txt = {
	name = 'Spectrals',
  },
  keys = {
    'c_familiar',
    'c_grim',
    'c_incantation',
    'c_talisman',
    'c_aura',
    'c_wraith',
    'c_sigil',
    'c_ouija',
    'c_ectoplasm',
    'c_immolate',
    'c_ankh',
    'c_deja_vu',
    'c_hex',
    'c_trance',
    'c_medium',
    'c_cryptid',
    'c_soul',
    'c_black_hole'
  },
  original_sheet = true,
  soul = "hsEnhancers.png",
  localization = true
})

TexturePack({
  key = 'JimboStuck', -- the key of the texture
  textures = {
	'js_jojers', 
	'js_spectrals'
  }, 
  loc_txt = { 
    name = 'JimboStuck',
    text = {
	'Various Homestuck Resprites', 
	'{C:inactive}(Jokers, Spectrals, etc.){}'
    }
  }
})

-----------------------------------------------------------
-- You should only need to change things above this line --
-----------------------------------------------------------

SMODS.Atlas{  
    key = atlas_key .. "_lc",
    px = 71,
    py = 95,
    path = atlas_path,
    prefix_config = {key = false}, -- See end of file for notes
}

if atlas_path_hc then
    SMODS.Atlas{  
        key = atlas_key .. "_hc",
        px = 71,
        py = 95,
        path = atlas_path_hc,
        prefix_config = {key = false}, -- See end of file for notes
    }
end

for _, suit in ipairs(suits) do
    SMODS.DeckSkin{
        key = suit .. "_skin",
        suit = suit:gsub("^%l", string.upper),
        ranks = ranks,
        lc_atlas = atlas_key .. "_lc",
        hc_atlas = (atlas_path_hc and atlas_key .. "_hc") or atlas_key .. "_lc",
        loc_txt = {
            ["en-us"] = description
        },
        posStyle = "deck",
	display_ranks = display
    }
end

-- Notes:

-- The current version of Steamodded has a bug with prefixes in mods including `DeckSkin`s.
-- By manually including the prefix in the atlas' key, this should keep the mod functional
-- even after this bug is fixed.