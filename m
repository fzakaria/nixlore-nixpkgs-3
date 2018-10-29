From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: include "options" directory in "data" output
Date: Mon, 29 Oct 2018 19:16:19 +0000
Message-ID: <49408.c434043234@nixpkgs.nixlore.dev>
In-Reply-To: <49408@nixpkgs.nixlore.dev>
References: <49408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49408#issuecomment-434043234
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49408&attempt_id=8a5742e0-cbbd-4c8f-ac66-e0acabf21287)

Attempted: gitea

Partial log (click to expand)
```
        /nix/store/r2v4zhhdlgakyjj902lrykdzchwvahh6-go-1.11/share/go/src/cmd/compile/internal/gc/main.go:628 +0x25cc fp=0x400056bf20 sp=0x400056b890 pc=0x5ee20c
main.main()
        /nix/store/r2v4zhhdlgakyjj902lrykdzchwvahh6-go-1.11/share/go/src/cmd/compile/main.go:51 +0x8c fp=0x400056bf90 sp=0x400056bf20 pc=0x6e655c
runtime.main()
        /nix/store/r2v4zhhdlgakyjj902lrykdzchwvahh6-go-1.11/share/go/src/runtime/proc.go:201 +0x204 fp=0x400056bfd0 sp=0x400056bf90 pc=0x39614
runtime.goexit()
        /nix/store/r2v4zhhdlgakyjj902lrykdzchwvahh6-go-1.11/share/go/src/runtime/asm_arm64.s:1114 +0x4 fp=0x400056bfd0 sp=0x400056bfd0 pc=0x61f34
code.gitea.io/gitea/vendor/github.com/RoaringBitmap/roaring
builder for '/nix/store/x63gclfvhydpn6dhmbrzzcyf2in5l00y-gitea-1.5.2.drv' failed with exit code 46
error: build of '/nix/store/x63gclfvhydpn6dhmbrzzcyf2in5l00y-gitea-1.5.2.drv' failed
```
