From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: fix CVE-2017-15132
Date: Thu, 01 Feb 2018 03:06:31 +0000
Message-ID: <34483.c362144411@nixpkgs.nixlore.dev>
In-Reply-To: <34483@nixpkgs.nixlore.dev>
References: <34483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34483#issuecomment-362144411
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34483&attempt_id=none)

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/cxh98bpkhkya58b7bwdlg721n9m4ar87-system-units.drv’: 4 dependencies couldn't be built
building path(s) ‘/nix/store/d56zhd0ymrz4346c9mp7m18rnji57yn1-users-groups.json’
cannot build derivation ‘/nix/store/vn7nxaqs454gv0rz3dvcy8wvr074szgp-etc.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/bx2qmjkm0cdd72zp7ylmjfy2pspkihdv-nixos-system-machine-18.03.git.90496ed.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/5fki1fdbb7jqjhyjrj52wjzbs5hvn5ik-closure-info.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/abg01yhf4ys5gdnj4qcmf2n7qrfjymgl-run-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/xikx9l5lykayamyrvvwswr3ddacsiycp-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/3rxipaj69cs7kqhy26lyp57r4iymszy0-nixos-test-driver-dovecot.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/w5wqihycywkbigrd9rw3kbmsba8qqd1x-vm-test-run-dovecot.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/w5wqihycywkbigrd9rw3kbmsba8qqd1x-vm-test-run-dovecot.drv’ failed
```
