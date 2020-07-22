From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grass: Fails to build with "MySQL includes directory [...] does not exist." on NixOS 19.09
Date: Wed, 22 Jul 2020 17:55:42 +0000
Message-ID: <72772.c662598100@nixpkgs.nixlore.dev>
In-Reply-To: <72772@nixpkgs.nixlore.dev>
References: <72772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72772#issuecomment-662598100
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build problems seem indeed to be fixed in both NixOS 20.03 and NixOS unstable.

```bash
nix build -f channel:nixos-unstable grass
```
and
```bash
nix build -f channel:nixos-20.03 grass
```
both succeed.

Closing this issue. Let's file a separate one for the runtime errors.
