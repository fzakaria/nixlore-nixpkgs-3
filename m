From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passt: enable structuredAttrs
Date: Sat, 26 Dec 2026 11:45:19 +0000
Message-ID: <607344.c8092157752@nixpkgs.nixlore.dev>
In-Reply-To: <607344@nixpkgs.nixlore.dev>
References: <607344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607344#issuecomment-8092157752
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607344`
Commit: `2d7712fb91d91600f3e1613b8fdad5df43ce46e9`

---
### `x86_64-linux`

  ❌ 9 packages failed to build:

- apx-gui
- lixPackageSets.git.nix-du
- lixPackageSets.git.nix-serve-ng
- lixPackageSets.latest.nix-du (lixPackageSets.lix_2_96.nix-du)
- lixPackageSets.latest.nix-serve-ng (lixPackageSets.lix_2_96.nix-serve-ng)
- lixPackageSets.stable.nix-du (lixPackageSets.lix_2_95.nix-du)
- sh4d0wup
- ramalama
- lixStatic

  ✅ 83 packages built:

- ansible-builder (python314Packages.ansible-builder)
- buildah
- apx
- collectd
- ansible-navigator
- field-monitor
- gnome-boxes
- krunvm
- glances
- appvm
- libvirt
- libvirt-dbus
- libvirt-glib
- libvmi
- haskellPackages.nix-serve-ng
- lixPackageSets.git.colmena
- lixPackageSets.git.lix
- lixPackageSets.git.nil
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-init
- lixPackageSets.git.nix-update
- lixPackageSets.git.nixos-anywhere
- lixPackageSets.git.nixos-rebuild
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-reviewFull
- lixPackageSets.git.nurl
- lixPackageSets.latest.colmena (lixPackageSets.lix_2_96.colmena)
- lixPackageSets.latest.lix (lixPackageSets.lix_2_96.lix)
- lixPackageSets.latest.nil (lixPackageSets.lix_2_96.nil)
- lixPackageSets.latest.nix-direnv (lixPackageSets.lix_2_96.nix-direnv)
- lixPackageSets.latest.nix-eval-jobs (lixPackageSets.lix_2_96.nix-eval-jobs)
- lixPackageSets.latest.nix-fast-build (lixPackageSets.lix_2_96.nix-fast-build)
- lixPackageSets.latest.nix-init (lixPackageSets.lix_2_96.nix-init)
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_96.nix-update)
- lixPackageSets.latest.nixos-anywhere (lixPackageSets.lix_2_96.nixos-anywhere)
- lixPackageSets.latest.nixos-rebuild (lixPackageSets.lix_2_96.nixos-rebuild)
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_96.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-reviewFull (lixPackageSets.lix_2_96.nixpkgs-reviewFull)
- lixPackageSets.latest.nurl (lixPackageSets.lix_2_96.nurl)
- lixPackageSets.stable.colmena (lixPackageSets.lix_2_95.colmena)
- lix (lixPackageSets.stable.lix)
- lixPackageSets.stable.nil (lixPackageSets.lix_2_95.nil)
- lixPackageSets.stable.nix-direnv (lixPackageSets.lix_2_95.nix-direnv)
- lixPackageSets.stable.nix-eval-jobs (lixPackageSets.lix_2_95.nix-eval-jobs)
- lixPackageSets.stable.nix-fast-build (lixPackageSets.lix_2_95.nix-fast-build)
- lixPackageSets.stable.nix-init (lixPackageSets.lix_2_95.nix-init)
- lixPackageSets.stable.nix-serve-ng (lixPackageSets.lix_2_95.nix-serve-ng)
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_95.nix-update)
- lixPackageSets.stable.nixos-anywhere (lixPackageSets.lix_2_95.nixos-anywhere)
- lixPackageSets.stable.nixos-rebuild (lixPackageSets.lix_2_95.nixos-rebuild)
- lixPackageSets.stable.nixpkgs-review (lixPackageSets.lix_2_95.nixpkgs-review)
- lixPackageSets.stable.nixpkgs-reviewFull (lixPackageSets.lix_2_95.nixpkgs-reviewFull)
- lixPackageSets.stable.nurl (lixPackageSets.lix_2_95.nurl)
- libguestfs (python314Packages.guestfs)
- mgmt
- minikube
- muvm
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- librenms
- passt
- perlPackages.SysVirt (perl5Packages.SysVirt)
- podman
- podman-bootc
- out-of-tree
- prometheus-libvirt-exporter
- python314Packages.libvirt-python
- nix-serve-ng
- python315Packages.guestfs
- python315Packages.libvirt-python
- podman-desktop
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- rubyPackages_4_0.ruby-libvirt
- snouty
- virt-manager
- virt-top
- virt-viewer
- virtnbdbackup
- vagrant
- python315Packages.ansible-builder
- diffoscope
- virt-v2v

---

Error logs: `x86_64-linux`

lixPackageSets.git.nix-du
<pre>failures:
    autodetect_optimised
    autodetect_un_optimised
    filter_number_non_root
    filter_number_root_kept
    filter_number_root_not_kept
    filter_size_non_root
    filter_size_root_kept
    filter_size_root_not_kept
    k2_1
    keep_both
    keep_outputs
    optimise
    rooted_lazy
    rooted_simple
    simple

test result: FAILED. 0 passed; 15 failed; 0 ignored; 0 measured; 0 filtered out; finished in 47.37s

error: test failed, to rerun pass `--test common`</pre>

lixPackageSets.git.nix-serve-ng
<pre>[3 of 3] Compiling Main             ( src/Main.hs, dist/build/nix-serve/nix-serve-tmp/Main.o )
cbits/nix.cpp: In function ‘void queryPathInfo(const char*, PathInfo*)’:
cbits/nix.cpp:196:39: error:
     error: ‘const struct nix::Hash’ has no member named ‘to_string’; did you mean ‘to_sri’?
      196 |     copyString(validPathInfo-&gt;narHash.to_string(nix::HashFormat::Base32, true), &amp;output-&gt;narHash);
          |                                       ^~~~~~~~~
          |                                       to_sri
    |
196 |     copyString(validPathInfo-&gt;narHash.to_string(nix::HashFormat::Base32, true), &amp;output-&gt;narHash);
    |                                       ^

cbits/nix.cpp:196:54: error:
     error: ‘nix::HashFormat’ has not been declared
      196 |     copyString(validPathInfo-&gt;narHash.to_string(nix::HashFormat::Base32, true), &amp;output-&gt;narHash);
          |                                                      ^~~~~~~~~~
    |
196 |     copyString(validPathInfo-&gt;narHash.to_string(nix::HashFormat::Base32, true), &amp;output-&gt;narHash);
    |                                                      ^

`c++&#x27; failed in phase `C++ Compiler&#x27;. (Exit code: 1)</pre>

lixPackageSets.latest.nix-du
<pre>failures:
    autodetect_optimised
    autodetect_un_optimised
    filter_number_non_root
    filter_number_root_kept
    filter_number_root_not_kept
    filter_size_non_root
    filter_size_root_kept
    filter_size_root_not_kept
    k2_1
    keep_both
    keep_outputs
    optimise
    rooted_lazy
    rooted_simple
    simple

test result: FAILED. 0 passed; 15 failed; 0 ignored; 0 measured; 0 filtered out; finished in 47.36s

error: test failed, to rerun pass `--test common`</pre>

lixPackageSets.stable.nix-du
<pre>failures:
    autodetect_optimised
    autodetect_un_optimised
    filter_number_non_root
    filter_number_root_kept
    filter_number_root_not_kept
    filter_size_non_root
    filter_size_root_kept
    filter_size_root_not_kept
    k2_1
    keep_both
    keep_outputs
    optimise
    rooted_lazy
    rooted_simple
    simple

test result: FAILED. 0 passed; 15 failed; 0 ignored; 0 measured; 0 filtered out; finished in 47.33s

error: test failed, to rerun pass `--test common`</pre>

lixStatic
<pre>Checking for function &quot;sysconf&quot; : YES
Checking for function &quot;close_range&quot; : NO
Configuring lix-base.pc using configuration
Configuring lix.pc using configuration
meson.build:647: WARNING: Consider using the built-in option for sanitizers instead of using &quot;-fsanitize=signed-integer-overflow&quot;.
meson.build:648: WARNING: Consider using the built-in option for sanitizers instead of using &quot;-fsanitize=signed-integer-overflow&quot;.
Program capnp found: YES (/nix/store/kfzbj2damzaqwqpzy5jr0fhccdi9qbap-capnproto-1.5.0/bin/capnp)
Configuring capnpc_wrapper.configured using configuration
Program hexdump found: YES (/nix/store/56xzi2cw7j4yar55b7gk9076vnazzsvw-util-linux-minimal-2.42.4-bin/bin/hexdump)
Configuring config.h using configuration
Run-time dependency rnix-0.12-rs found: NO  (tried pkg-config and cmake)
Looking for a fallback subproject for the dependency rnix-0.12-rs

Executing subproject rnix-0.12-rs method cargo for machine: host

lix/lix-doc/meson.build:1: WARNING: Cargo subproject is an experimental feature and has no backwards compatibility guarantees.

lix/lix-doc/meson.build:1:7: ERROR: Compiler rustc -C linker=cc cannot compile programs.

A full log can be found at /build/source/build/meson-logs/meson-log.txt</pre>
