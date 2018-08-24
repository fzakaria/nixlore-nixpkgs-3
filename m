From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davmail: 4.8.0 -> 4.8.6
Date: Fri, 24 Aug 2018 13:29:49 +0000
Message-ID: <45584.c415759101@nixpkgs.nixlore.dev>
In-Reply-To: <45584@nixpkgs.nixlore.dev>
References: <45584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45584#issuecomment-415759101
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45584&attempt_id=3b4d34b2-a182-43c4-92ac-941cacab4bbf)

Attempted: davmail

Partial log (click to expand)
```
'./lib/woodstox-core-asl-4.1.2.jar' -> '/nix/store/smz0a71p979ppb58mpznajd978wkl425-davmail-4.8.6/share/davmail/lib/woodstox-core-asl-4.1.2.jar'
'./lib/xercesImpl-2.8.1.jar' -> '/nix/store/smz0a71p979ppb58mpznajd978wkl425-davmail-4.8.6/share/davmail/lib/xercesImpl-2.8.1.jar'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/smz0a71p979ppb58mpznajd978wkl425-davmail-4.8.6
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/smz0a71p979ppb58mpznajd978wkl425-davmail-4.8.6/bin
patching script interpreter paths in /nix/store/smz0a71p979ppb58mpznajd978wkl425-davmail-4.8.6
/nix/store/smz0a71p979ppb58mpznajd978wkl425-davmail-4.8.6/share/davmail/davmail.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/smz0a71p979ppb58mpznajd978wkl425-davmail-4.8.6...
/nix/store/smz0a71p979ppb58mpznajd978wkl425-davmail-4.8.6
```
