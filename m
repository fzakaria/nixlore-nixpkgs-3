From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] [WIP] PHP: Make the default package more sane
Date: Tue, 17 Mar 2020 19:20:05 +0000
Message-ID: <82794.c600252527@nixpkgs.nixlore.dev>
In-Reply-To: <82794@nixpkgs.nixlore.dev>
References: <82794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82794#issuecomment-600252527
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just completed the `nixpkgs-review` run again. All packages that aren't marked as broken does build. I will assume that all packages within `phpPackages` does work just as is.

The ones I'm not sure if they work during runtime are the following:
 - [ ] adminer
 - [ ] arcanist
 - [ ] drush
 - [ ] icingaweb2
 - [ ] kcachegrind
 - [ ] lsp-plugins
 - [ ] matomo-beta
 - [ ] nagios
 - [ ] nextcloud-news-updater
 - [ ] phoronix-test-suite
 - [ ] piwik
 - [ ] pulseeffects
 - [ ] qcachegrind
 - [ ] unit
 - [ ] wp-cli
 - [ ] yle-dl
