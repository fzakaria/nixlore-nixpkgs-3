From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: akonadi_folderarchive_agent is not found in kdepim
Date: Fri, 10 Oct 2014 10:44:46 +0000
Message-ID: <4451.c58639758@nixpkgs.nixlore.dev>
In-Reply-To: <4451@nixpkgs.nixlore.dev>
References: <4451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4451#issuecomment-58639758
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even with a clean account this fails. I've a nixos system with global kde 4.12 (just for kdm, no pim) and for the user I have installed 
kdelibs-4.14.1
kdepim-4.14.1
kmix-4.14.1
nepomuk-core-4.14.1
nepomuk-widgets-4.14.1
networkmanagement-0.9.0.9
akonadi-1.13.0

$ akonadictl status
Akonadi Control: running
Akonadi Server: running
search paths:  ("/home/oever/.nix-profile/lib/qt4/plugins", "/home/oever/.nix-profile/lib/kde4/plugins", "/nix/var/nix/profiles/default/lib/qt4/plugins", "/nix/var/nix/profiles/default/lib/kde4/plugins", "/run/current-system/sw/lib/qt4/plugins", "/run/current-system/sw/lib/kde4/plugins", "/home/oever/.kde/lib/kde4/plugins/", "/nix/store/b34ad8j0mgm5v0bqgiwg03g0hv0anvqj-user-environment/lib/kde4/plugins/", "/nix/store/gzaahnrkjzmw9ph1az41r8n8n8s8kjpg-system-path/lib/kde4/plugins/", "/nix/store/1xl13ifb00sbx189bpiw9yaslahpqz9i-kdelibs-4.14.1/lib/kde4/plugins/", "/nix/store/y6pwc8a6a5hqrxs0p48di8y73vjjla44-akonadi-1.13.0/lib/plugins/", "/nix/store/slc965z8jmdgrzf5vrxl4b1ijzhaiw6a-qt-4.8.6/lib/qt4/plugins", "/nix/store/y6pwc8a6a5hqrxs0p48di8y73vjjla44-akonadi-1.13.0/bin", "/nix/store/vf1kwcbkvpxmb6phkyprf1qmspmm0s0v-musescore-1.3/lib/qt4/plugins", "/nix/store/b34ad8j0mgm5v0bqgiwg03g0hv0anvqj-user-environment/lib/kde4/plugins", "/nix/store/74yq9q7i6aisa0pmknynghmrxgy0yh22-qt-4.8.6/lib/qt4/plugins", "/nix/store/gzaahnrkjzmw9ph1az41r8n8n8s8kjpg-system-path/lib/kde4/plugins", "/nix/store/1xl13ifb00sbx189bpiw9yaslahpqz9i-kdelibs-4.14.1/lib/kde4/plugins", "/nix/store/y6pwc8a6a5hqrxs0p48di8y73vjjla44-akonadi-1.13.0/lib/plugins", "/home/oever/.kde/lib/kde4/", "/nix/store/b34ad8j0mgm5v0bqgiwg03g0hv0anvqj-user-environment/lib/kde4/", "/nix/store/gzaahnrkjzmw9ph1az41r8n8n8s8kjpg-system-path/lib/kde4/", "/nix/store/1xl13ifb00sbx189bpiw9yaslahpqz9i-kdelibs-4.14.1/lib/kde4/") 
Akonadi Server Search Support: available (Remote Search)
Available Agent Types: akonadi_archivemail_agent, akonadi_folderarchive_agent, akonadi_followupreminder_agent, akonadi_mailfilter_agent, akonadi_notes_agent, akonadi_sendlater_agent
