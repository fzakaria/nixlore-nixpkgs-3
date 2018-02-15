From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zathura: make compatible with darwin
Date: Thu, 15 Feb 2018 10:06:35 +0000
Message-ID: <34973.c365880180@nixpkgs.nixlore.dev>
In-Reply-To: <34973@nixpkgs.nixlore.dev>
References: <34973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34973#issuecomment-365880180
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34973&attempt_id=4e2ec815-aecc-435a-8faf-8af42e42c086)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6i3v670rprb4q58l7zfk8qsijwcin1bs-zathura-pdf-mupdf-0.3.2
shrinking /nix/store/6i3v670rprb4q58l7zfk8qsijwcin1bs-zathura-pdf-mupdf-0.3.2/lib/pdf.so
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6i3v670rprb4q58l7zfk8qsijwcin1bs-zathura-pdf-mupdf-0.3.2/lib 
patching script interpreter paths in /nix/store/6i3v670rprb4q58l7zfk8qsijwcin1bs-zathura-pdf-mupdf-0.3.2
checking for references to /tmp/nix-build-zathura-pdf-mupdf-0.3.2.drv-0 in /nix/store/6i3v670rprb4q58l7zfk8qsijwcin1bs-zathura-pdf-mupdf-0.3.2...
building path(s) ‘/nix/store/bvs3aiww1xahidh4qfpm0wn8yd0hhwz5-zathura-with-plugins-0.3.8’
/nix/store/bvs3aiww1xahidh4qfpm0wn8yd0hhwz5-zathura-with-plugins-0.3.8
```
