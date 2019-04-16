From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot depend on pytorch + CUDA in sandboxed build
Date: Tue, 16 Apr 2019 11:26:14 +0000
Message-ID: <51671.c483620374@nixpkgs.nixlore.dev>
In-Reply-To: <51671@nixpkgs.nixlore.dev>
References: <51671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51671#issuecomment-483620374
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me:

```
> echo $LD_LIBRARY_PATH
/nix/store/8xdz8smf4jlzy2dj155xw6f266sbvdnb-sane-config/lib/sane /run/opengl-driver/lib /run/opengl-driver-32/lib
```
