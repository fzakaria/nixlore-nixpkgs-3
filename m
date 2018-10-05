From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: 9.24 -> 9.25
Date: Fri, 05 Oct 2018 21:27:04 +0000
Message-ID: <47934.c427503564@nixpkgs.nixlore.dev>
In-Reply-To: <47934@nixpkgs.nixlore.dev>
References: <47934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47934#issuecomment-427503564
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47934&attempt_id=883488f5-708c-47b8-b9dc-28882c245e27)

Attempted: ghostscript

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ddfpkbzlk2n0nad8n1rqwm18m4dg0jld-ghostscript-9.25-man
gzipping man pages under /nix/store/ddfpkbzlk2n0nad8n1rqwm18m4dg0jld-ghostscript-9.25-man/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ddfpkbzlk2n0nad8n1rqwm18m4dg0jld-ghostscript-9.25-man
checking for references to /build in /nix/store/ddfpkbzlk2n0nad8n1rqwm18m4dg0jld-ghostscript-9.25-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/5mrvrh4v80gwgvdm0ph4l52ly9z4ajnk-ghostscript-9.25-doc
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5mrvrh4v80gwgvdm0ph4l52ly9z4ajnk-ghostscript-9.25-doc
checking for references to /build in /nix/store/5mrvrh4v80gwgvdm0ph4l52ly9z4ajnk-ghostscript-9.25-doc...
/nix/store/l2ayh1jaijn4mgwgskjyfdardrmvwg1j-ghostscript-9.25
```
