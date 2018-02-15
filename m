From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [17.09] irssi 1.0.7
Date: Thu, 15 Feb 2018 20:30:11 +0000
Message-ID: <35019.c366052013@nixpkgs.nixlore.dev>
In-Reply-To: <35019@nixpkgs.nixlore.dev>
References: <35019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35019#issuecomment-366052013
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35019&attempt_id=10f9aba1-ceb7-467b-9e8a-a56759179e38)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-irssi-otr-1.0.2.drv-0/irssi-otr-v1.0.2-src'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/59x6fprkbkkrgb058mdsfgylnm2xmbhl-irssi-otr-1.0.2
shrinking /nix/store/59x6fprkbkkrgb058mdsfgylnm2xmbhl-irssi-otr-1.0.2/lib/irssi/modules/libotr.so
stripping (with flags -S) in /nix/store/59x6fprkbkkrgb058mdsfgylnm2xmbhl-irssi-otr-1.0.2/lib 
patching script interpreter paths in /nix/store/59x6fprkbkkrgb058mdsfgylnm2xmbhl-irssi-otr-1.0.2
checking for references to /tmp/nix-build-irssi-otr-1.0.2.drv-0 in /nix/store/59x6fprkbkkrgb058mdsfgylnm2xmbhl-irssi-otr-1.0.2...
/nix/store/gl2czd8xzkj91fca18n4cc9ihni570m7-irssi-1.0.7
/nix/store/59x6fprkbkkrgb058mdsfgylnm2xmbhl-irssi-otr-1.0.2
```
