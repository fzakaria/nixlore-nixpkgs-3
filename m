From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wkhtmltopdf build failed on darwin
Date: Sun, 17 Apr 2016 01:40:53 +0000
Message-ID: <11861.c210936438@nixpkgs.nixlore.dev>
In-Reply-To: <11861@nixpkgs.nixlore.dev>
References: <11861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11861#issuecomment-210936438
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[...]
-- Installing: /nix/store/5zh0msbvn6m7q5zmkh1caj3vdhq3ni9p-mariadb-10.1.9/etc/mysql/my.cnf
error: install_name_tool: no LC_RPATH load command with path: /nix/store/5zh0msbvn6m7q5zmkh1caj3vdhq3ni9p-mariadb-10.1.9/lib found in: /nix/store/v83p66hzck801v8lxp0qzcik2062cgm1-mariadb-10.1.9-lib/lib/libmysqlclient.18.dylib (for architecture x86_64), required for specified option "-delete_rpath /nix/store/5zh0msbvn6m7q5zmkh1caj3vdhq3ni9p-mariadb-10.1.9/lib"
builder for ‘/nix/store/la5n28gac7xmk4iixljnjj6yhr5598l5-mariadb-10.1.9.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/hi3mwxi1b7n0y76yw8wiagsg1jrwmlj2-qt-mod-4.8.7.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/c2wpaa31l02nl8g4n9cp01bxfmvqk5sp-wkhtmltopdf-0.12.3.2-src’
killing process 70923
cannot build derivation ‘/nix/store/56ki634ga22vixr7f2bakzaga71a6gs9-wkhtmltopdf-0.12.3.2.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/56ki634ga22vixr7f2bakzaga71a6gs9-wkhtmltopdf-0.12.3.2.drv’ failed
```
