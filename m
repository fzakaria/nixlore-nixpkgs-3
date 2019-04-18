From: "neirenoir" <neirenoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam runtime does not build
Date: Thu, 18 Apr 2019 21:35:34 +0000
Message-ID: <59851.c484697784@nixpkgs.nixlore.dev>
In-Reply-To: <59851@nixpkgs.nixlore.dev>
References: <59851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59851#issuecomment-484697784
X-GitHub-Login: neirenoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seconding this. In addition, it seems Steam won't run at all due to an outdated `steamrt`, so an update is urgent.
```
mkdir: cannot create directory ‘/nix/store/nvkirkk91ak1n33039jc3fabvz1scqm3-steam-fhs/steamrt/pinned_libs_32’: Read-only file system
mkdir: cannot create directory ‘/nix/store/nvkirkk91ak1n33039jc3fabvz1scqm3-steam-fhs/steamrt/pinned_libs_64’: Read-only file system
internal error: /steamrt/setup.sh is missing, this runtime is invalid or corrupted
```
