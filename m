From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add versions to packages missing it
Date: Thu, 24 May 2018 08:24:33 +0000
Message-ID: <41009.c391631629@nixpkgs.nixlore.dev>
In-Reply-To: <41009@nixpkgs.nixlore.dev>
References: <41009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41009#issuecomment-391631629
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41009&attempt_id=a97164cd-c52c-4491-be6c-3ec81e683d23)

Attempted: okteta, simgrid

The following builds were skipped because they don't evaluate on x86_64-linux: atlassian-cli, renoise

Partial log (click to expand)
```
shrinking /nix/store/35kmyvj69pqgiw2lm2bngw4v8x6vmalb-simgrid-3.17/bin/graphicator
shrinking /nix/store/35kmyvj69pqgiw2lm2bngw4v8x6vmalb-simgrid-3.17/bin/smpimain
shrinking /nix/store/35kmyvj69pqgiw2lm2bngw4v8x6vmalb-simgrid-3.17/lib/libsimgrid.so.3.17
gzipping man pages under /nix/store/35kmyvj69pqgiw2lm2bngw4v8x6vmalb-simgrid-3.17/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/35kmyvj69pqgiw2lm2bngw4v8x6vmalb-simgrid-3.17/lib  /nix/store/35kmyvj69pqgiw2lm2bngw4v8x6vmalb-simgrid-3.17/bin
patching script interpreter paths in /nix/store/35kmyvj69pqgiw2lm2bngw4v8x6vmalb-simgrid-3.17
checking for references to /build in /nix/store/35kmyvj69pqgiw2lm2bngw4v8x6vmalb-simgrid-3.17...
/nix/store/x566ksywp0rwsffk9r379i68r7vry1ql-okteta-17.12.3
/nix/store/35kmyvj69pqgiw2lm2bngw4v8x6vmalb-simgrid-3.17
```
