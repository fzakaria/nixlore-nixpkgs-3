From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/fontconfig: harmonize with penultimate
Date: Tue, 20 Aug 2019 12:18:17 +0000
Message-ID: <67071.c522987726@nixpkgs.nixlore.dev>
In-Reply-To: <67071@nixpkgs.nixlore.dev>
References: <67071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67071#issuecomment-522987726
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```ShellSession
$ git checkout channels/nixos-unstable
$ git diff --shortstat --no-index nixos/modules/config/fonts/fontconfig{,-penultimate}.nix
 1 file changed, 231 insertions(+), 408 deletions(-)
$ git diff --shortstat --ignore-all-space --no-index nixos/modules/config/fonts/fontconfig{,-penultimate}.nix
 1 file changed, 122 insertions(+), 299 deletions(-)

$ git checkout fontconfig-harmonization
$ git diff --shortstat --no-index nixos/modules/config/fonts/fontconfig{,-penultimate}.nix
 1 file changed, 85 insertions(+), 252 deletions(-)
$ git diff --shortstat --ignore-all-space --no-index nixos/modules/config/fonts/fontconfig{,-penultimate}.nix
 1 file changed, 82 insertions(+), 249 deletions(-)
```

It can be harmonized even more but I am tired of it now.

cc @worldofpeace
