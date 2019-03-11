From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libguestfs fails install test on unstable
Date: Mon, 11 Mar 2019 07:42:09 +0000
Message-ID: <55656.c471434903@nixpkgs.nixlore.dev>
In-Reply-To: <55656@nixpkgs.nixlore.dev>
References: <55656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55656#issuecomment-471434903
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get very far in the build:
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6
shrinking /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6/lib/perl5/site_perl/5.28.1/x86_64-linux-thread-multi/auto/Sys/Guestfs/Guestfs.so
shrinking /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6/lib/libguestfs.so.0.504.0
shrinking /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6/lib/ocaml/stublibs/dllv2v_test_harness.so
shrinking /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6/lib/ocaml/stublibs/dllmlguestfs.so
shrinking /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6/bin/.virt-filesystems-wrapped
shrinking /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6/bin/.virt-ls-wrapped
shrinking /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6/bin/.virt-diff-wrapped
shrinking /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6/bin/.virt-make-fs-wrapped
shrinking /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6/bin/.virt-cat-wrapped
shrinking /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6/bin/.guestfish-wrapped
shrinking /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6/bin/.virt-resize-wrapped
shrinking /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6/bin/.virt-builder-wrapped
shrinking /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6/bin/.virt-format-wrapped
shrinking /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6/bin/.virt-inspector-wrapped
shrinking /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6/bin/.virt-customize-wrapped
shrinking /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6/bin/.virt-index-validate-wrapped
shrinking /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6/bin/.virt-builder-repository-wrapped
shrinking /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6/bin/.virt-sparsify-wrapped
shrinking /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6/bin/.virt-df-wrapped
shrinking /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6/bin/.virt-dib-wrapped
shrinking /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6/bin/.virt-tail-wrapped
shrinking /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6/bin/.virt-sysprep-wrapped
shrinking /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6/bin/.libguestfs-test-tool-wrapped
shrinking /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6/bin/.virt-get-kernel-wrapped
shrinking /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6/bin/.virt-log-wrapped
shrinking /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6/bin/.virt-rescue-wrapped
shrinking /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6/bin/.virt-v2v-copy-to-local-wrapped
shrinking /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6/bin/.virt-alignment-scan-wrapped
shrinking /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6/bin/.virt-v2v-wrapped
shrinking /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6/bin/.virt-edit-wrapped
shrinking /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6/bin/.guestmount-wrapped
shrinking /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6/bin/.guestunmount-wrapped
gzipping man pages under /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6/share/man/
strip is /nix/store/0y7jmqnj48ikjh37n3dl9kqw9hnn68nq-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6/lib  /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6/bin
patching script interpreter paths in /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6
checking for references to /build/ in /nix/store/avg2l2qmmz0q4x8gw85mpqv3m196dszf-libguestfs-1.38.6...
running install tests
Formatting 'disk1.img', fmt=qcow2 size=10737418240 cluster_size=65536 lazy_refcounts=off refcount_bits=16
*stdin*:2: libguestfs: error: appliance closed the connection unexpectedly.
This usually means the libguestfs appliance crashed.
Do:
  export LIBGUESTFS_DEBUG=1 LIBGUESTFS_TRACE=1
and run the command again.  For further information, read:
  http://libguestfs.org/guestfs-faq.1.html#debugging-libguestfs
You can also run 'libguestfs-test-tool' and post the *complete* output
into a bug report or message to the libguestfs mailing list.
*stdin*:2: libguestfs: error: /nix/store/6k68ps8r7pqalf77wfkpv8h7b36f5fv6-qemu-3.1.0/bin/qemu-kvm exited with error status 1.
To see full error messages you may need to enable debugging.
Do:
  export LIBGUESTFS_DEBUG=1 LIBGUESTFS_TRACE=1
and run the command again.  For further information, read:
  http://libguestfs.org/guestfs-faq.1.html#debugging-libguestfs
You can also run 'libguestfs-test-tool' and post the *complete* output
into a bug report or message to the libguestfs mailing list.
*stdin*:2: libguestfs: error: guestfs_launch failed.
This usually means the libguestfs appliance failed to start or crashed.
Do:
  export LIBGUESTFS_DEBUG=1 LIBGUESTFS_TRACE=1
and run the command again.  For further information, read:
  http://libguestfs.org/guestfs-faq.1.html#debugging-libguestfs
You can also run 'libguestfs-test-tool' and post the *complete* output
into a bug report or message to the libguestfs mailing list.
builder for '/nix/store/2pbdwhiick3061g8k5amwzjqp1mjqldc-libguestfs-1.38.6.drv' failed with exit code 1
cannot build derivation '/nix/store/zn1fh72dpxb8n4nrlwvnqiijaxi64l7j-vagrant-2.2.3.drv': 1 dependencies couldn't be built
```

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.105, NixOS, 19.09pre172038.5d3fd3674a6 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(etu): `""`
 - channels(root): `"nixos-19.09pre172038.5d3fd3674a6, home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
