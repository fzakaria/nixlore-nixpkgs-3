From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsharp: init at 4.1.7
Date: Thu, 06 Apr 2017 08:30:09 +0000
Message-ID: <24385.c292105251@nixpkgs.nixlore.dev>
In-Reply-To: <24385@nixpkgs.nixlore.dev>
References: <24385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24385#issuecomment-292105251
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks F*, at least on darwin; the logs ends with:
```
cp: cannot stat '/nix/store/nijphlmsphkcacam191wpp2r1gczsqvy-fsharp-4.1.7/lib/mono/4.5/FSharp.Core.dll': No such file or directory
builder for ‘/nix/store/ba2rg0i86m3d56aihqd5z1qkb6xz7fzh-fstar-0.9.2.0.drv’ failed with exit code 1
```
