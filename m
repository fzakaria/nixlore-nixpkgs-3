From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git, gpgme: use default texinfo
Date: Sun, 09 Sep 2018 00:06:54 +0000
Message-ID: <46404.c419681179@nixpkgs.nixlore.dev>
In-Reply-To: <46404@nixpkgs.nixlore.dev>
References: <46404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46404#issuecomment-419681179
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46404&attempt_id=34fb2b9f-c523-439f-afd3-51fa790d5536)

Attempted: git, gpgme

Partial log (click to expand)
```
strip is /nix/store/gsywj1aslzxxlgnarpl5h73f0fj0balx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0xl1b3q1mx9mqb67wjsfk3q58paa53pf-gpgme-1.11.1-dev/lib  /nix/store/0xl1b3q1mx9mqb67wjsfk3q58paa53pf-gpgme-1.11.1-dev/bin
patching script interpreter paths in /nix/store/0xl1b3q1mx9mqb67wjsfk3q58paa53pf-gpgme-1.11.1-dev
checking for references to /build in /nix/store/0xl1b3q1mx9mqb67wjsfk3q58paa53pf-gpgme-1.11.1-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/skfkgw36nxrlys71szgvcfz96fv93j0q-gpgme-1.11.1-info
strip is /nix/store/gsywj1aslzxxlgnarpl5h73f0fj0balx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/skfkgw36nxrlys71szgvcfz96fv93j0q-gpgme-1.11.1-info
checking for references to /build in /nix/store/skfkgw36nxrlys71szgvcfz96fv93j0q-gpgme-1.11.1-info...
/nix/store/my1a0hk4hfhv7mbrbprd9p41ipg4cbl9-git-2.18.0
/nix/store/g8lw9yqrn3s5n55ms36s9mrycq5c1si0-gpgme-1.11.1
```
