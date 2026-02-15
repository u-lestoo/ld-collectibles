fx_version 'cerulean'
games { 'rdr3' }

author 'Lesto Designs'
description 'RSG Collectibles with OX Integration'
version '1.0.0'

lua54 'yes'

shared_scripts {
    '@ox_lib/init.lua',      
    'config.lua'             
}

client_scripts {
    'client.lua'
}

server_scripts {
    'server.lua'
}

dependencies {
    'rsg-core',
    'ox_lib',
    'ox_target',
    'ox_inventory'
}