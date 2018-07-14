From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: add gtk2 dependency
Date: Sat, 14 Jul 2018 20:03:11 +0000
Message-ID: <43379.c405046534@nixpkgs.nixlore.dev>
In-Reply-To: <43379@nixpkgs.nixlore.dev>
References: <43379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43379#issuecomment-405046534
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43379&attempt_id=4396182c-59a2-4e22-a608-96372cf2dd43)

Attempted: electron

The following builds were skipped because they don't evaluate on x86_64-darwin: rambox

Partial log (click to expand)
```

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


these paths will be fetched (33.16 MiB download, 115.18 MiB unpacked):
  /nix/store/hfpc484f4f7cfkrkinpap2d194r2fcva-electron-1.8.2
copying path '/nix/store/hfpc484f4f7cfkrkinpap2d194r2fcva-electron-1.8.2' from 'https://cache.nixos.org'...
/nix/store/hfpc484f4f7cfkrkinpap2d194r2fcva-electron-1.8.2
```
