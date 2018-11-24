From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openiscsi: 2.0-873 -> 2.0-877
Date: Sat, 24 Nov 2018 11:37:25 +0000
Message-ID: <50873.c441361696@nixpkgs.nixlore.dev>
In-Reply-To: <50873@nixpkgs.nixlore.dev>
References: <50873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50873#issuecomment-441361696
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50873&attempt_id=7862866c-2639-42ef-8d7b-1b3d384ec7d9)

Attempted: openiscsi

Partial log (click to expand)
```
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ch6cvnvk80bqhnf08fp5yjd3g16xbirv-open-iscsi-2.0.877/lib  /nix/store/ch6cvnvk80bqhnf08fp5yjd3g16xbirv-open-iscsi-2.0.877/sbin
patching script interpreter paths in /nix/store/ch6cvnvk80bqhnf08fp5yjd3g16xbirv-open-iscsi-2.0.877
/nix/store/ch6cvnvk80bqhnf08fp5yjd3g16xbirv-open-iscsi-2.0.877/sbin/iscsi_offload: interpreter directive changed from "/bin/bash" to "/nix/store/n2hjbpkf4c0m48945ivxs3lmsczzw2rg-bash-4.4-p23/bin/bash"
/nix/store/ch6cvnvk80bqhnf08fp5yjd3g16xbirv-open-iscsi-2.0.877/sbin/iscsi_discovery: interpreter directive changed from "/bin/bash" to "/nix/store/n2hjbpkf4c0m48945ivxs3lmsczzw2rg-bash-4.4-p23/bin/bash"
/nix/store/ch6cvnvk80bqhnf08fp5yjd3g16xbirv-open-iscsi-2.0.877/sbin/iscsi-gen-initiatorname: interpreter directive changed from "/bin/bash" to "/nix/store/n2hjbpkf4c0m48945ivxs3lmsczzw2rg-bash-4.4-p23/bin/bash"
/nix/store/ch6cvnvk80bqhnf08fp5yjd3g16xbirv-open-iscsi-2.0.877/sbin/iscsi_fw_login: interpreter directive changed from "/bin/bash" to "/nix/store/n2hjbpkf4c0m48945ivxs3lmsczzw2rg-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/ch6cvnvk80bqhnf08fp5yjd3g16xbirv-open-iscsi-2.0.877...
moving /nix/store/ch6cvnvk80bqhnf08fp5yjd3g16xbirv-open-iscsi-2.0.877/sbin/* to /nix/store/ch6cvnvk80bqhnf08fp5yjd3g16xbirv-open-iscsi-2.0.877/bin
/nix/store/ch6cvnvk80bqhnf08fp5yjd3g16xbirv-open-iscsi-2.0.877
```
