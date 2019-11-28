From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake builds can't find `pthread.h`
Date: Thu, 28 Nov 2019 19:18:09 +0000
Message-ID: <74303.c559587688@nixpkgs.nixlore.dev>
In-Reply-To: <74303@nixpkgs.nixlore.dev>
References: <74303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74303#issuecomment-559587688
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build nixpkgs.polybar` builds from your channels, not the repo, you're looking for:

```
nix build -f . polybar
```
