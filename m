From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib2geom: init at 1.0
Date: Tue, 22 Oct 2019 10:53:08 +0000
Message-ID: <50286.c544906295@nixpkgs.nixlore.dev>
In-Reply-To: <50286@nixpkgs.nixlore.dev>
References: <50286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50286#issuecomment-544906295
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Thanks for your PR :)

I just tried to install 18420530975cc77345bc0d94ce5d53a8a0369528 on NixOS 19.03 (`cd nixpkgs/ && nix-env -iA inkscape1 -f .`) with the following result:
```sh
inkscape --version
/home/mk/.nix-profile/bin/inkscape: error while loading shared libraries: libinkscape_base.so: cannot open shared object file: No such file or directory
```
