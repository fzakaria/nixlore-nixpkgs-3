From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Darwin stdenv tweaks
Date: Thu, 05 Jul 2018 18:46:32 +0000
Message-ID: <43040.c402817514@nixpkgs.nixlore.dev>
In-Reply-To: <43040@nixpkgs.nixlore.dev>
References: <43040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43040#issuecomment-402817514
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43040&attempt_id=46f03901-42f6-4b6a-b13a-6dc3b057977d)

Attempted: libuv

The following builds were skipped because they don't evaluate on x86_64-linux: darwin.security_tool

Partial log (click to expand)
```

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


these paths will be fetched (0.08 MiB download, 0.29 MiB unpacked):
  /nix/store/51dyby08yrm0kfbhw6lrlxzn35l3m3fa-libuv-1.21.0
copying path '/nix/store/51dyby08yrm0kfbhw6lrlxzn35l3m3fa-libuv-1.21.0' from 'https://cache.nixos.org'...
/nix/store/51dyby08yrm0kfbhw6lrlxzn35l3m3fa-libuv-1.21.0
```
