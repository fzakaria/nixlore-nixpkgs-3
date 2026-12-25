From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bulwark: 1.14.2 -> 1.25.2, nixos/bulwark: update & improve module, add themes support, bulwark-plugins: add missing plugins from extension store, update
Date: Fri, 25 Dec 2026 01:12:38 +0000
Message-ID: <574920.c8051819710@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920#issuecomment-8051819710
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225011238.59onAcbLZ9vU-kW9C7NPU1Usvrqgu5c-avqaY6q0kIw@z>

How do we deal with plugin removals? Is it necessary to set an alias like for normal [package removals](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#deprecatingremoving-packages)? I assume this is also not done for e.g. Nextcloud plugins.

Because https://github.com/samuelmiller36/bulwark-gpg is archived and I am not sure how sustainable https://github.com/shukiv/plugins (libravatar plugin) is, which is just a fork of the example plugin repo with a single commit from 6 months ago, done by AI.
