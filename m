From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apvlv: fix build with gcc7
Date: Fri, 09 Mar 2018 19:54:54 +0000
Message-ID: <36680.c371927939@nixpkgs.nixlore.dev>
In-Reply-To: <36680@nixpkgs.nixlore.dev>
References: <36680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36680#issuecomment-371927939
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36680&attempt_id=8e623170-bdbb-4c46-a185-ba7fc87cf298)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/v6x1x8hg7kcmai1751mpsniadkd7jm2v-apvlv-0.1.5/bin/apvlv
shrinking RPATHs of ELF executables and libraries in /nix/store/v6x1x8hg7kcmai1751mpsniadkd7jm2v-apvlv-0.1.5
shrinking /nix/store/v6x1x8hg7kcmai1751mpsniadkd7jm2v-apvlv-0.1.5/bin/.apvlv-wrapped
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/v6x1x8hg7kcmai1751mpsniadkd7jm2v-apvlv-0.1.5/bin 
patching script interpreter paths in /nix/store/v6x1x8hg7kcmai1751mpsniadkd7jm2v-apvlv-0.1.5
checking for references to /tmp/nix-build-apvlv-0.1.5.drv-0 in /nix/store/v6x1x8hg7kcmai1751mpsniadkd7jm2v-apvlv-0.1.5...
/nix/store/v6x1x8hg7kcmai1751mpsniadkd7jm2v-apvlv-0.1.5
```
