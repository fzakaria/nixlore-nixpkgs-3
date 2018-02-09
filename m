From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.patator: init at 0.7
Date: Fri, 09 Feb 2018 15:23:57 +0000
Message-ID: <34642.c364464263@nixpkgs.nixlore.dev>
In-Reply-To: <34642@nixpkgs.nixlore.dev>
References: <34642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34642#issuecomment-364464263
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A dependency can't be built:
```sh
nix build python3.pkgs.cx_oracle -f .
builder for '/nix/store/6k80zw21b9chd00lqya0vfj03y8s91xw-oracle-instantclient12.2-basic-12.2.0.1.0-1.x86_64.rpm.drv' failed to produce output path '/nix/store/3ly42sshg74lqk1vw2fksagq6zd3sz0g-oracle-instantclient12.2-basic-12.2.0.1.0-1.x86_64.rpm'
cannot build derivation '/nix/store/1g1bbai4y39zx3b4y26c2waip8ymygdf-oracle-instantclient-12.2.0.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pqy6859y8xs0gkd5758faz28aff6300d-python3.6-cx_Oracle-6.1.drv': 1 dependencies couldn't be built
[0 built (1 failed)]
error: build of '/nix/store/pqy6859y8xs0gkd5758faz28aff6300d-python3.6-cx_Oracle-6.1.drv' failed
```
