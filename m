From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.numcodecs: 0.16.5 -> 0.17.1
Date: Wed, 30 Dec 2026 21:51:52 +0000
Message-ID: <601825.rc5103437595@nixpkgs.nixlore.dev>
In-Reply-To: <601825.patch.9012297825f4@nixpkgs.nixlore.dev>
References: <601825@nixpkgs.nixlore.dev> <601825.patch.9012297825f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601825#discussion_r5103437595
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numcodecs/default.nix b/pkgs/development/python-modules/numcodecs/default.nix

I get this error here:
```
../meson.build:1:0: ERROR: Value "true" (of type "string") for option "avx2" is not one of the choices. Possible choices are (as string): "enabled", "disabled", "auto".
```
