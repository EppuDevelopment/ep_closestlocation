fx_version 'cerulean'
game 'gta5'
lua54 'yes'

author 'EP Development'
version '1.0.0'

shared_scripts {
    '@ox_lib/init.lua',
    'config.lua',
}

client_scripts {
    'client/locations.lua',
}

files {
    'locales/*.json',
}

dependency 'ox_lib'
