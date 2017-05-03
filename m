From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin stable channel on top of release-XX.XX branches
Date: Wed, 03 May 2017 14:29:32 +0000
Message-ID: <25479.c298927747@nixpkgs.nixlore.dev>
In-Reply-To: <25479@nixpkgs.nixlore.dev>
References: <25479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25479#issuecomment-298927747
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exactly; it seems like the criteria should be set in code and Hydra manages the channel following the git branch. If both channels end up on the same git hash, all the better, but if they don't, it's not the end of the world. Then as we develop/grow as a community and figure out ways to enable sensible cross-platform testing (perhaps @Ericson2314's cross-compilation work or some of the weirder stuff we've been discussing in ##nix-darwin), we can improve our consistency and possibly reunite the two channels. Nobody would love it more than me if we had enough Darwin contributors to be able to guarantee that the channel was always healthy 😄
