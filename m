From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdwarf: 20170709 -> 20180129
Date: Sun, 11 Mar 2018 15:45:46 +0000
Message-ID: <36606.c372125054@nixpkgs.nixlore.dev>
In-Reply-To: <36606@nixpkgs.nixlore.dev>
References: <36606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36606#issuecomment-372125054
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36606&attempt_id=244cdc30-4561-45c4-b1e5-f74a6172f66b)

Partial log (click to expand)
```
gcc   -g -O2 -I. -I. -I../libdwarf -I./../libdwarf   -DCONFPREFIX=/nix/store/rivl8f0x78zx7x825f6kf30rabrg9br5-dwarfdump-20180129/lib  -o dwarfdump addrmap.o checkutil.o dwarfdump.o dwconf.o esb.o glflags.o helpertree.o macrocheck.o print_abbrevs.o print_aranges.o print_debugfission.o print_die.o print_dnames.o print_frames.o print_gdbindex.o print_lines.o print_locs.o print_macro.o print_macros.o print_pubnames.o print_ranges.o print_reloc.o print_sections.o print_section_groups.o print_static_funcs.o print_static_vars.o print_strings.o print_types.o print_weaknames.o sanitized.o section_bitmaps.o strstrnocase.o uri.o common.o makename.o naming.o dwgetopt.o dwarf_tsearchbal.o     -L../libdwarf -ldwarf -lelf    
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rivl8f0x78zx7x825f6kf30rabrg9br5-dwarfdump-20180129
shrinking /nix/store/rivl8f0x78zx7x825f6kf30rabrg9br5-dwarfdump-20180129/bin/dwarfdump
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rivl8f0x78zx7x825f6kf30rabrg9br5-dwarfdump-20180129/bin 
patching script interpreter paths in /nix/store/rivl8f0x78zx7x825f6kf30rabrg9br5-dwarfdump-20180129
checking for references to /tmp/nix-build-dwarfdump-20180129.drv-0 in /nix/store/rivl8f0x78zx7x825f6kf30rabrg9br5-dwarfdump-20180129...
/nix/store/rivl8f0x78zx7x825f6kf30rabrg9br5-dwarfdump-20180129
```
