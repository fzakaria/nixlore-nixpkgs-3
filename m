From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.26_=E2=86=92_3.28?=
Date: Sun, 18 Mar 2018 00:52:37 +0000
Message-ID: <36893.c373964185@nixpkgs.nixlore.dev>
In-Reply-To: <36893@nixpkgs.nixlore.dev>
References: <36893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36893#issuecomment-373964185
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hedning I tested the `postInstall` hack and it is no use:

```
JS ERROR: Error: Requiring GWeather, version none: Failed to load typelib file '/nix/store/ww6sz9b1xl5nwpndcgxzrb7r72ssqyjd-libgweather-3.28.0/lib/girepository-1.0/GWeather-3.0.typelib' for namespace 'GWeather': Typelib size 269488148 does not match 12823
```
