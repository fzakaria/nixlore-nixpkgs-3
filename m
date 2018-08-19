From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: darwin/linux fix dlopen("libjansson.so.4")
Date: Sun, 19 Aug 2018 19:13:27 +0000
Message-ID: <45324.c414148967@nixpkgs.nixlore.dev>
In-Reply-To: <45324@nixpkgs.nixlore.dev>
References: <45324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45324#issuecomment-414148967
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45324&attempt_id=4edd2a37-a6c0-413a-a5e6-32b0d3d8c583)

Attempted: libvirt

Partial log (click to expand)
```
Removing /nix/store/jqijf49nycl31xcjs42rnsirpphdhdwb-libvirt-4.6.0/share/gtk-doc
rmdir: failed to remove '/nix/store/jqijf49nycl31xcjs42rnsirpphdhdwb-libvirt-4.6.0/share': Directory not empty
gzipping man pages under /nix/store/jqijf49nycl31xcjs42rnsirpphdhdwb-libvirt-4.6.0/share/man/
strip is /nix/store/bg39mxc401qqxgjasxfgardi6xl2ikmc-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jqijf49nycl31xcjs42rnsirpphdhdwb-libvirt-4.6.0/lib  /nix/store/jqijf49nycl31xcjs42rnsirpphdhdwb-libvirt-4.6.0/libexec  /nix/store/jqijf49nycl31xcjs42rnsirpphdhdwb-libvirt-4.6.0/bin  /nix/store/jqijf49nycl31xcjs42rnsirpphdhdwb-libvirt-4.6.0/sbin
patching script interpreter paths in /nix/store/jqijf49nycl31xcjs42rnsirpphdhdwb-libvirt-4.6.0
/nix/store/jqijf49nycl31xcjs42rnsirpphdhdwb-libvirt-4.6.0/bin/virt-xml-validate: interpreter directive changed from "/bin/sh" to "/nix/store/avxlkpsr36xpnsy0byq2c4vxk6sw157a-bash-4.4-p23/bin/sh"
/nix/store/jqijf49nycl31xcjs42rnsirpphdhdwb-libvirt-4.6.0/libexec/libvirt-guests.sh: interpreter directive changed from "/bin/sh" to "/nix/store/avxlkpsr36xpnsy0byq2c4vxk6sw157a-bash-4.4-p23/bin/sh"
moving /nix/store/jqijf49nycl31xcjs42rnsirpphdhdwb-libvirt-4.6.0/sbin/* to /nix/store/jqijf49nycl31xcjs42rnsirpphdhdwb-libvirt-4.6.0/bin
/nix/store/jqijf49nycl31xcjs42rnsirpphdhdwb-libvirt-4.6.0
```
