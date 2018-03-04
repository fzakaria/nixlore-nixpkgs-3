From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imlib2: 1.4.10 -> 1.5.0
Date: Sun, 04 Mar 2018 14:41:33 +0000
Message-ID: <35460.c370234316@nixpkgs.nixlore.dev>
In-Reply-To: <35460@nixpkgs.nixlore.dev>
References: <35460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35460#issuecomment-370234316
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35460&attempt_id=d127987a-0b15-46aa-8996-f78d2f06f0d0)

Partial log (click to expand)
```
trying http://kent.dl.sourceforge.net/sourceforge/enlightenment/imlib2-1.5.0.tar.bz2
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0   313    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download imlib2-1.5.0.tar.bz2 from any mirror
builder for '/nix/store/pwvn79rg6jqnh753gx34ladywy0v6nsl-imlib2-1.5.0.tar.bz2.drv' failed with exit code 1
cannot build derivation '/nix/store/w0pdfrs9fbpjqazs57bkqkxkz78v483h-imlib2-1.5.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/w0pdfrs9fbpjqazs57bkqkxkz78v483h-imlib2-1.5.0.drv' failed
```
