From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcrypt: disable tests w/musl, seems to hang
Date: Sun, 17 Jun 2018 23:29:34 +0000
Message-ID: <42146.c397913664@nixpkgs.nixlore.dev>
In-Reply-To: <42146@nixpkgs.nixlore.dev>
References: <42146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42146#issuecomment-397913664
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42146&attempt_id=87516dbb-ab6d-4f71-8f80-45278f8f6f68)

Attempted: libgcrypt

Partial log (click to expand)
```
these paths will be fetched (0.45 MiB download, 1.44 MiB unpacked):
  /nix/store/15djki9fy45azrpnf3cxyy2jmrjymr7p-libgcrypt-1.8.3
  /nix/store/jfrrwb33bs6il3xdm79w8jl2frqnnl8z-libgpg-error-1.28
copying path '/nix/store/jfrrwb33bs6il3xdm79w8jl2frqnnl8z-libgpg-error-1.28' from 'https://cache.nixos.org'...
copying path '/nix/store/15djki9fy45azrpnf3cxyy2jmrjymr7p-libgcrypt-1.8.3' from 'https://cache.nixos.org'...
/nix/store/15djki9fy45azrpnf3cxyy2jmrjymr7p-libgcrypt-1.8.3
```
