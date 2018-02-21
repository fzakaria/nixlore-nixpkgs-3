From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update Mozilla sops to the latest version
Date: Wed, 21 Feb 2018 16:41:43 +0000
Message-ID: <35277.c367389138@nixpkgs.nixlore.dev>
In-Reply-To: <35277@nixpkgs.nixlore.dev>
References: <35277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35277#issuecomment-367389138
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35277&attempt_id=45cb4e06-f50f-48be-9fe8-1d34665484b0)

Partial log (click to expand)
```
/nix/store/mfbrm993sznqfxsp2gsny2xlqyjfds5c-sops-3.0.2/share/go/src/go.mozilla.org/sops/vendor/golang.org/x/sys/plan9/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash"
/nix/store/mfbrm993sznqfxsp2gsny2xlqyjfds5c-sops-3.0.2/share/go/src/go.mozilla.org/sops/vendor/golang.org/x/sys/plan9/mksysnum_plan9.sh: interpreter directive changed from "/bin/sh" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/sh"
/nix/store/mfbrm993sznqfxsp2gsny2xlqyjfds5c-sops-3.0.2/share/go/src/go.mozilla.org/sops/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash"
/nix/store/mfbrm993sznqfxsp2gsny2xlqyjfds5c-sops-3.0.2/share/go/src/go.mozilla.org/sops/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash"
/nix/store/mfbrm993sznqfxsp2gsny2xlqyjfds5c-sops-3.0.2/share/go/src/go.mozilla.org/sops/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash -e"
/nix/store/mfbrm993sznqfxsp2gsny2xlqyjfds5c-sops-3.0.2/share/go/src/go.mozilla.org/sops/vendor/google.golang.org/genproto/regen.sh: interpreter directive changed from "/bin/bash" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash"
/nix/store/mfbrm993sznqfxsp2gsny2xlqyjfds5c-sops-3.0.2/share/go/src/go.mozilla.org/sops/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash"
/nix/store/mfbrm993sznqfxsp2gsny2xlqyjfds5c-sops-3.0.2/share/go/src/go.mozilla.org/sops/vendor/google.golang.org/grpc/vet.sh: interpreter directive changed from "/bin/bash" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash"
/nix/store/mfbrm993sznqfxsp2gsny2xlqyjfds5c-sops-3.0.2/share/go/src/go.mozilla.org/sops/vendor/gopkg.in/urfave/cli.v1/autocomplete/bash_autocomplete: interpreter directive changed from " /bin/bash" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash"
/nix/store/1vq63g3k85388v48xwin5p9qcfkwf952-sops-3.0.2-bin
```
