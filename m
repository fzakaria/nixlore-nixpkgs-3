From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numix-icon-theme-square: init at 2016-11-23
Date: Thu, 08 Dec 2016 11:15:44 +0000
Message-ID: <20988.c265716385@nixpkgs.nixlore.dev>
In-Reply-To: <20988@nixpkgs.nixlore.dev>
References: <20988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20988#issuecomment-265716385
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea why Travis reports hash mismatch. I have obtained the hash using `nix-prefetch-url`:

```
$ nix-prefetch-url -A numix-icon-theme-square.src
downloading ‘https://github.com/numixproject/numix-icon-theme-square/archive/1c30eb02aea3d95c49f95c212702b56e93ac9043.tar.gz’... [1026/0 KiB, 197.4 KiB/s]
unpacking...
path is ‘/nix/store/2l51clanpa5znk95acmdyjfyw3v8qq4c-numix-icon-theme-square-1c30eb02aea3d95c49f95c212702b56e93ac9043-src’
1d2car4dsh1dnim9jlakm035ydqd1f115cagm6zm8gwa5w9annag

$ grep sha256 pkgs/data/icons/numix-icon-theme-square/default.nix
    sha256 = "1d2car4dsh1dnim9jlakm035ydqd1f115cagm6zm8gwa5w9annag";
```
