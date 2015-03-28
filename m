From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: improve cross platform support & fix licensing issues, resolves #7013
Date: Sat, 28 Mar 2015 17:13:15 +0000
Message-ID: <7047.c87270532@nixpkgs.nixlore.dev>
In-Reply-To: <7047@nixpkgs.nixlore.dev>
References: <7047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7047#issuecomment-87270532
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirming @spwhitt's experience:

``` bash
$ nix-build -A ffmpeg
error: Package ‘frei0r-plugins-1.4’ in ‘/Users/ht/src/nixpkgs/pkgs/development/libraries/frei0r/default.nix:16’ is not supported on ‘x86_64-darwin’, refusing to evaluate.
```
