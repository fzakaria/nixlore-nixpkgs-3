From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] riot-{web,desktop}: 1.3.3 -> 1.3.5
Date: Wed, 18 Sep 2019 17:37:17 +0000
Message-ID: <69035.c532788646@nixpkgs.nixlore.dev>
In-Reply-To: <69035@nixpkgs.nixlore.dev>
References: <69035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69035#issuecomment-532788646
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I meant shouldn't have https://github.com/pacien/nixpkgs/blob/e32515aa92b3982e26915175339444b4d0c6ef22/pkgs/applications/networking/instant-messengers/riot/riot-desktop-yarndeps.nix changed?

`riot-desktop-yarndeps.nix` is generated from `riot-web/electron_app/yarn.lock`, not `riot-web/yarn.lock`, which is the one that changed.
