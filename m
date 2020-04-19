From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improvements to the NixOS Hardened Profile
Date: Sun, 19 Apr 2020 10:54:14 +0000
Message-ID: <73763.c616102766@nixpkgs.nixlore.dev>
In-Reply-To: <73763@nixpkgs.nixlore.dev>
References: <73763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73763#issuecomment-616102766
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `environment.memoryAllocator.provider = "graphene-hardened";`

- rustc works,
- thunderbird works,
- firefox does not work,
- nix stopped working:
```
$ nixos-rebuild test
building Nix...
building the system configuration...
error: out of memory
```
