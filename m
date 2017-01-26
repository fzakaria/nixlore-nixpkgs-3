From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Thu, 26 Jan 2017 08:56:36 +0000
Message-ID: <16654.c275337441@nixpkgs.nixlore.dev>
In-Reply-To: <16654@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#issuecomment-275337441
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ixmatus I see you found my branch with the fixes :) - the main invocation is from a current checkout of my or your branch:

```
nixos-rebuild -I nixos=$PWD/nixos -I nixpkgs=$PWD switch
```

but I will also run tests later, e.g.:

```
cd nixos/tests && nix-build login.nix
```
