From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.earley_ocaml: init at 1.0.2
Date: Thu, 24 May 2018 05:00:49 +0000
Message-ID: <40884.c391588763@nixpkgs.nixlore.dev>
In-Reply-To: <40884@nixpkgs.nixlore.dev>
References: <40884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40884#issuecomment-391588763
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40884&attempt_id=cd5ab9aa-ce84-4676-b234-5b15c99b4b40)

Attempted: ocamlPackages.earley_ocaml

Partial log (click to expand)
```
Installed /nix/store/kqi0mzkncbfw29mqvbbm8n43fmzcwm61-ocaml4.06.1-earley_ocaml-1.0.2/lib/ocaml/4.06.1/site-lib/earley_ocaml/META
install -m 755 pa_ocaml /nix/store/kqi0mzkncbfw29mqvbbm8n43fmzcwm61-ocaml4.06.1-earley_ocaml-1.0.2/bin
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kqi0mzkncbfw29mqvbbm8n43fmzcwm61-ocaml4.06.1-earley_ocaml-1.0.2
shrinking /nix/store/kqi0mzkncbfw29mqvbbm8n43fmzcwm61-ocaml4.06.1-earley_ocaml-1.0.2/bin/pa_ocaml
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kqi0mzkncbfw29mqvbbm8n43fmzcwm61-ocaml4.06.1-earley_ocaml-1.0.2/lib  /nix/store/kqi0mzkncbfw29mqvbbm8n43fmzcwm61-ocaml4.06.1-earley_ocaml-1.0.2/bin
patching script interpreter paths in /nix/store/kqi0mzkncbfw29mqvbbm8n43fmzcwm61-ocaml4.06.1-earley_ocaml-1.0.2
checking for references to /build in /nix/store/kqi0mzkncbfw29mqvbbm8n43fmzcwm61-ocaml4.06.1-earley_ocaml-1.0.2...
/nix/store/kqi0mzkncbfw29mqvbbm8n43fmzcwm61-ocaml4.06.1-earley_ocaml-1.0.2
```
