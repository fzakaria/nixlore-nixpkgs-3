From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp: get rid of compiler from the runtime closure
Date: Tue, 06 Nov 2018 01:09:47 +0000
Message-ID: <49812.c436094773@nixpkgs.nixlore.dev>
In-Reply-To: <49812@nixpkgs.nixlore.dev>
References: <49812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49812#issuecomment-436094773
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49812&attempt_id=968d9040-43ad-4da0-ac22-99d4029e01e9)

Attempted: gimp

Partial log (click to expand)
```
wrapping `/nix/store/3ins7rj32cravqb55yqmnq2bjsmfk2g5-gimp-2.10.6/lib/gimp/2.0/plug-ins/palette-to-gradient/palette-to-gradient.py'...
wrapping `/nix/store/3ins7rj32cravqb55yqmnq2bjsmfk2g5-gimp-2.10.6/lib/gimp/2.0/plug-ins/palette-sort/palette-sort.py'...
wrapping `/nix/store/3ins7rj32cravqb55yqmnq2bjsmfk2g5-gimp-2.10.6/lib/gimp/2.0/plug-ins/palette-offset/palette-offset.py'...
wrapping `/nix/store/3ins7rj32cravqb55yqmnq2bjsmfk2g5-gimp-2.10.6/lib/gimp/2.0/plug-ins/histogram-export/histogram-export.py'...
wrapping `/nix/store/3ins7rj32cravqb55yqmnq2bjsmfk2g5-gimp-2.10.6/lib/gimp/2.0/plug-ins/gradients-save-as-css/gradients-save-as-css.py'...
wrapping `/nix/store/3ins7rj32cravqb55yqmnq2bjsmfk2g5-gimp-2.10.6/lib/gimp/2.0/plug-ins/foggify/foggify.py'...
wrapping `/nix/store/3ins7rj32cravqb55yqmnq2bjsmfk2g5-gimp-2.10.6/lib/gimp/2.0/plug-ins/file-openraster/file-openraster.py'...
wrapping `/nix/store/3ins7rj32cravqb55yqmnq2bjsmfk2g5-gimp-2.10.6/lib/gimp/2.0/plug-ins/colorxhtml/colorxhtml.py'...
wrapping `/nix/store/3ins7rj32cravqb55yqmnq2bjsmfk2g5-gimp-2.10.6/lib/gimp/2.0/plug-ins/python-console/python-console.py'...
/nix/store/3ins7rj32cravqb55yqmnq2bjsmfk2g5-gimp-2.10.6
```
