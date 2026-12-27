From: "ilovelinux" <ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.11] python3Packages.datamodel-code-generator: 0.71.0 -> 0.116.0
Date: Sun, 27 Dec 2026 15:32:26 +0000
Message-ID: <607536.c8123891099@nixpkgs.nixlore.dev>
In-Reply-To: <607536@nixpkgs.nixlore.dev>
References: <607536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607536#issuecomment-8123891099
X-GitHub-Login: ilovelinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607536`
Commit: `af4acb686c44076255feb0555aa114aa65a3ea05`

---
### `x86_64-linux`

  ❌ 675 packages failed to build:

- datamodel-code-generator
- keymap-drawer
- graphify
- nix-manipulator
- python313Packages.compliance-trestle
- python313Packages.dspy
- python313Packages.keymap-drawer
- python313Packages.datamodel-code-generator
- python313Packages.tree-sitter-config
- python313Packages.tree-sitter-grammars.tree-sitter-ada
- python313Packages.tree-sitter-grammars.tree-sitter-adl
- python313Packages.tree-sitter-grammars.tree-sitter-agda
- python313Packages.tree-sitter-grammars.tree-sitter-alloy
- python313Packages.tree-sitter-grammars.tree-sitter-amber
- python313Packages.tree-sitter-grammars.tree-sitter-astro
- python313Packages.tree-sitter-grammars.tree-sitter-awk
- python313Packages.tree-sitter-grammars.tree-sitter-bash
- python313Packages.tree-sitter-grammars.tree-sitter-basic
- python313Packages.tree-sitter-grammars.tree-sitter-bass
- python313Packages.tree-sitter-grammars.tree-sitter-beancount
- python313Packages.tree-sitter-grammars.tree-sitter-bibtex
- python313Packages.tree-sitter-grammars.tree-sitter-bicep
- python313Packages.tree-sitter-grammars.tree-sitter-bitbake
- python313Packages.tree-sitter-grammars.tree-sitter-blade
- python313Packages.tree-sitter-grammars.tree-sitter-blueprint
- python313Packages.tree-sitter-grammars.tree-sitter-bqn
- python313Packages.tree-sitter-grammars.tree-sitter-c
- python313Packages.tree-sitter-grammars.tree-sitter-c-sharp
- python313Packages.tree-sitter-grammars.tree-sitter-c3
- python313Packages.tree-sitter-grammars.tree-sitter-caddyfile
- python313Packages.tree-sitter-grammars.tree-sitter-cairo
- python313Packages.tree-sitter-grammars.tree-sitter-capnp
- python313Packages.tree-sitter-grammars.tree-sitter-cel
- python313Packages.tree-sitter-grammars.tree-sitter-chuck
- python313Packages.tree-sitter-grammars.tree-sitter-circom
- python313Packages.tree-sitter-grammars.tree-sitter-clarity
- python313Packages.tree-sitter-grammars.tree-sitter-clojure
- python313Packages.tree-sitter-grammars.tree-sitter-cmake
- python313Packages.tree-sitter-grammars.tree-sitter-comment
- python313Packages.tree-sitter-grammars.tree-sitter-commonlisp
- python313Packages.tree-sitter-grammars.tree-sitter-concerto
- python313Packages.tree-sitter-grammars.tree-sitter-cpon
- python313Packages.tree-sitter-grammars.tree-sitter-cpp
- python313Packages.tree-sitter-grammars.tree-sitter-crystal
- python313Packages.tree-sitter-grammars.tree-sitter-css
- python313Packages.tree-sitter-grammars.tree-sitter-csv
- python313Packages.tree-sitter-grammars.tree-sitter-cuda
- python313Packages.tree-sitter-grammars.tree-sitter-cue
- python313Packages.tree-sitter-grammars.tree-sitter-cylc
- python313Packages.tree-sitter-grammars.tree-sitter-cython
- python313Packages.tree-sitter-grammars.tree-sitter-d
- python313Packages.tree-sitter-grammars.tree-sitter-dart
- python313Packages.tree-sitter-grammars.tree-sitter-dbml
- python313Packages.tree-sitter-grammars.tree-sitter-debian
- python313Packages.tree-sitter-grammars.tree-sitter-devicetree
- python313Packages.tree-sitter-grammars.tree-sitter-dhall
- python313Packages.tree-sitter-grammars.tree-sitter-diff
- python313Packages.tree-sitter-grammars.tree-sitter-djot
- python313Packages.tree-sitter-grammars.tree-sitter-dockerfile
- python313Packages.tree-sitter-grammars.tree-sitter-dot
- python313Packages.tree-sitter-grammars.tree-sitter-doxyfile
- python313Packages.tree-sitter-grammars.tree-sitter-drools
- python313Packages.tree-sitter-grammars.tree-sitter-dtd
- python313Packages.tree-sitter-grammars.tree-sitter-dune
- python313Packages.tree-sitter-grammars.tree-sitter-dunstrc
- python313Packages.tree-sitter-grammars.tree-sitter-earthfile
- python313Packages.tree-sitter-grammars.tree-sitter-ebnf
- python313Packages.tree-sitter-grammars.tree-sitter-edoc
- python313Packages.tree-sitter-grammars.tree-sitter-eex
- python313Packages.tree-sitter-grammars.tree-sitter-eiffel
- python313Packages.tree-sitter-grammars.tree-sitter-elisp
- python313Packages.tree-sitter-grammars.tree-sitter-elixir
- python313Packages.tree-sitter-grammars.tree-sitter-elm
- python313Packages.tree-sitter-grammars.tree-sitter-elvish
- python313Packages.tree-sitter-grammars.tree-sitter-embedded-perl
- python313Packages.tree-sitter-grammars.tree-sitter-embedded-template
- python313Packages.tree-sitter-grammars.tree-sitter-erlang
- python313Packages.tree-sitter-grammars.tree-sitter-esdl
- python313Packages.tree-sitter-grammars.tree-sitter-factor
- python313Packages.tree-sitter-grammars.tree-sitter-fennel
- python313Packages.tree-sitter-grammars.tree-sitter-fga
- python313Packages.tree-sitter-grammars.tree-sitter-fidl
- python313Packages.tree-sitter-grammars.tree-sitter-fish
- python313Packages.tree-sitter-grammars.tree-sitter-flatbuffers
- python313Packages.tree-sitter-grammars.tree-sitter-forth
- python313Packages.tree-sitter-grammars.tree-sitter-fortran
- python313Packages.tree-sitter-grammars.tree-sitter-freebasic
- python313Packages.tree-sitter-grammars.tree-sitter-fsharp
- python313Packages.tree-sitter-grammars.tree-sitter-fstar
- python313Packages.tree-sitter-grammars.tree-sitter-gas
- python313Packages.tree-sitter-grammars.tree-sitter-gdscript
- python313Packages.tree-sitter-grammars.tree-sitter-gemini
- python313Packages.tree-sitter-grammars.tree-sitter-gherkin
- python313Packages.tree-sitter-grammars.tree-sitter-ghostty
- python313Packages.tree-sitter-grammars.tree-sitter-git-config
- python313Packages.tree-sitter-grammars.tree-sitter-git-rebase
- python313Packages.tree-sitter-grammars.tree-sitter-gitattributes
- python313Packages.tree-sitter-grammars.tree-sitter-gitcommit
- python313Packages.tree-sitter-grammars.tree-sitter-gitignore
- python313Packages.tree-sitter-grammars.tree-sitter-gleam
- python313Packages.tree-sitter-grammars.tree-sitter-glimmer
- python313Packages.tree-sitter-grammars.tree-sitter-glimmer-javascript
- python313Packages.tree-sitter-grammars.tree-sitter-glimmer-typescript
- python313Packages.tree-sitter-grammars.tree-sitter-glsl
- python313Packages.tree-sitter-grammars.tree-sitter-gn
- python313Packages.tree-sitter-grammars.tree-sitter-gnuplot
- python313Packages.tree-sitter-grammars.tree-sitter-go
- python313Packages.tree-sitter-grammars.tree-sitter-go-format-string
- python313Packages.tree-sitter-grammars.tree-sitter-go-template-helm
- python313Packages.tree-sitter-grammars.tree-sitter-godot-resource
- python313Packages.tree-sitter-grammars.tree-sitter-gomod
- python313Packages.tree-sitter-grammars.tree-sitter-gotmpl
- python313Packages.tree-sitter-grammars.tree-sitter-gowork
- python313Packages.tree-sitter-grammars.tree-sitter-gpr
- python313Packages.tree-sitter-grammars.tree-sitter-graphql
- python313Packages.tree-sitter-grammars.tree-sitter-gren
- python313Packages.tree-sitter-grammars.tree-sitter-groovy
- python313Packages.tree-sitter-grammars.tree-sitter-hare
- python313Packages.tree-sitter-grammars.tree-sitter-haskell
- python313Packages.tree-sitter-grammars.tree-sitter-haskell-literate
- python313Packages.tree-sitter-grammars.tree-sitter-haskell-persistent
- python313Packages.tree-sitter-grammars.tree-sitter-haxe
- python313Packages.tree-sitter-grammars.tree-sitter-hcl
- python313Packages.tree-sitter-grammars.tree-sitter-hdl
- python313Packages.tree-sitter-grammars.tree-sitter-heex
- python313Packages.tree-sitter-grammars.tree-sitter-hjson
- python313Packages.tree-sitter-grammars.tree-sitter-hledger
- python313Packages.tree-sitter-grammars.tree-sitter-hocon
- python313Packages.tree-sitter-grammars.tree-sitter-hoon
- python313Packages.tree-sitter-grammars.tree-sitter-hosts
- python313Packages.tree-sitter-grammars.tree-sitter-html
- python313Packages.tree-sitter-grammars.tree-sitter-htmldjango
- python313Packages.tree-sitter-grammars.tree-sitter-http
- python313Packages.tree-sitter-grammars.tree-sitter-hurl
- python313Packages.tree-sitter-grammars.tree-sitter-hyprlang
- python313Packages.tree-sitter-grammars.tree-sitter-iex
- python313Packages.tree-sitter-grammars.tree-sitter-ini
- python313Packages.tree-sitter-grammars.tree-sitter-ink
- python313Packages.tree-sitter-grammars.tree-sitter-inko
- python313Packages.tree-sitter-grammars.tree-sitter-janet-simple
- python313Packages.tree-sitter-grammars.tree-sitter-java
- python313Packages.tree-sitter-grammars.tree-sitter-javascript
- python313Packages.tree-sitter-grammars.tree-sitter-jinja2
- python313Packages.tree-sitter-grammars.tree-sitter-jjdescription
- python313Packages.tree-sitter-grammars.tree-sitter-jjrevset
- python313Packages.tree-sitter-grammars.tree-sitter-jjtemplate
- python313Packages.tree-sitter-grammars.tree-sitter-jq
- python313Packages.tree-sitter-grammars.tree-sitter-jsdoc
- python313Packages.tree-sitter-grammars.tree-sitter-json
- python313Packages.tree-sitter-grammars.tree-sitter-json5
- python313Packages.tree-sitter-grammars.tree-sitter-jsonnet
- python313Packages.tree-sitter-grammars.tree-sitter-julia
- python313Packages.tree-sitter-grammars.tree-sitter-just
- python313Packages.tree-sitter-grammars.tree-sitter-kcl
- python313Packages.tree-sitter-grammars.tree-sitter-kconfig
- python313Packages.tree-sitter-grammars.tree-sitter-kdl
- python313Packages.tree-sitter-grammars.tree-sitter-klog
- python313Packages.tree-sitter-grammars.tree-sitter-koka
- python313Packages.tree-sitter-grammars.tree-sitter-kotlin
- python313Packages.tree-sitter-grammars.tree-sitter-koto
- python313Packages.tree-sitter-grammars.tree-sitter-latex
- python313Packages.tree-sitter-grammars.tree-sitter-ld
- python313Packages.tree-sitter-grammars.tree-sitter-ldif
- python313Packages.tree-sitter-grammars.tree-sitter-lean
- python313Packages.tree-sitter-grammars.tree-sitter-ledger
- python313Packages.tree-sitter-grammars.tree-sitter-less
- python313Packages.tree-sitter-grammars.tree-sitter-linkerscript
- python313Packages.tree-sitter-grammars.tree-sitter-llvm
- python313Packages.tree-sitter-grammars.tree-sitter-llvm-mir
- python313Packages.tree-sitter-grammars.tree-sitter-log
- python313Packages.tree-sitter-grammars.tree-sitter-lpf
- python313Packages.tree-sitter-grammars.tree-sitter-lua
- python313Packages.tree-sitter-grammars.tree-sitter-lua-format-string
- python313Packages.tree-sitter-grammars.tree-sitter-luap
- python313Packages.tree-sitter-grammars.tree-sitter-luau
- python313Packages.tree-sitter-grammars.tree-sitter-mail
- python313Packages.tree-sitter-grammars.tree-sitter-make
- python313Packages.tree-sitter-grammars.tree-sitter-markdoc
- python313Packages.tree-sitter-grammars.tree-sitter-markdown
- python313Packages.tree-sitter-grammars.tree-sitter-markdown-inline
- python313Packages.tree-sitter-grammars.tree-sitter-matlab
- python313Packages.tree-sitter-grammars.tree-sitter-mermaid
- python313Packages.tree-sitter-grammars.tree-sitter-meson
- python313Packages.tree-sitter-grammars.tree-sitter-mojo
- python313Packages.tree-sitter-grammars.tree-sitter-move
- python313Packages.tree-sitter-grammars.tree-sitter-nasm
- python313Packages.tree-sitter-grammars.tree-sitter-nearley
- python313Packages.tree-sitter-grammars.tree-sitter-netlinx
- python313Packages.tree-sitter-grammars.tree-sitter-nginx
- python313Packages.tree-sitter-grammars.tree-sitter-nickel
- python313Packages.tree-sitter-grammars.tree-sitter-nim
- python313Packages.tree-sitter-grammars.tree-sitter-nix
- python313Packages.tree-sitter-grammars.tree-sitter-norg
- python313Packages.tree-sitter-grammars.tree-sitter-norg-meta
- python313Packages.tree-sitter-grammars.tree-sitter-nu
- python313Packages.tree-sitter-grammars.tree-sitter-objc
- python313Packages.tree-sitter-grammars.tree-sitter-ocaml
- python313Packages.tree-sitter-grammars.tree-sitter-ocaml-interface
- python313Packages.tree-sitter-grammars.tree-sitter-ocamllex
- python313Packages.tree-sitter-grammars.tree-sitter-odin
- python313Packages.tree-sitter-grammars.tree-sitter-odoc
- python313Packages.tree-sitter-grammars.tree-sitter-ohm
- python313Packages.tree-sitter-grammars.tree-sitter-opam
- python313Packages.tree-sitter-grammars.tree-sitter-opencl
- python313Packages.tree-sitter-grammars.tree-sitter-openscad
- python313Packages.tree-sitter-grammars.tree-sitter-org
- python313Packages.tree-sitter-grammars.tree-sitter-org-nvim
- python313Packages.tree-sitter-grammars.tree-sitter-pascal
- python313Packages.tree-sitter-grammars.tree-sitter-passwd
- python313Packages.tree-sitter-grammars.tree-sitter-pem
- python313Packages.tree-sitter-grammars.tree-sitter-penrose
- python313Packages.tree-sitter-grammars.tree-sitter-perl
- python313Packages.tree-sitter-grammars.tree-sitter-pest
- python313Packages.tree-sitter-grammars.tree-sitter-pgn
- python313Packages.tree-sitter-grammars.tree-sitter-php
- python313Packages.tree-sitter-grammars.tree-sitter-phpdoc
- python313Packages.tree-sitter-grammars.tree-sitter-picat
- python313Packages.tree-sitter-grammars.tree-sitter-pioasm
- python313Packages.tree-sitter-grammars.tree-sitter-pkl
- python313Packages.tree-sitter-grammars.tree-sitter-plank
- python313Packages.tree-sitter-grammars.tree-sitter-po
- python313Packages.tree-sitter-grammars.tree-sitter-pod
- python313Packages.tree-sitter-grammars.tree-sitter-ponylang
- python313Packages.tree-sitter-grammars.tree-sitter-powershell
- python313Packages.tree-sitter-grammars.tree-sitter-prisma
- python313Packages.tree-sitter-grammars.tree-sitter-prolog
- python313Packages.tree-sitter-grammars.tree-sitter-properties
- python313Packages.tree-sitter-grammars.tree-sitter-proto
- python313Packages.tree-sitter-grammars.tree-sitter-proverif
- python313Packages.tree-sitter-grammars.tree-sitter-prql
- python313Packages.tree-sitter-grammars.tree-sitter-ptx
- python313Packages.tree-sitter-grammars.tree-sitter-pug
- python313Packages.tree-sitter-grammars.tree-sitter-purescript
- python313Packages.tree-sitter-grammars.tree-sitter-python
- python313Packages.tree-sitter-grammars.tree-sitter-ql
- python313Packages.tree-sitter-grammars.tree-sitter-ql-dbscheme
- python313Packages.tree-sitter-grammars.tree-sitter-qmljs
- python313Packages.nix-manipulator
- python313Packages.tree-sitter-grammars.tree-sitter-query
- python313Packages.tree-sitter-grammars.tree-sitter-quint
- python313Packages.tree-sitter-grammars.tree-sitter-r
- python313Packages.tree-sitter-grammars.tree-sitter-razor
- python313Packages.tree-sitter-grammars.tree-sitter-readline
- python313Packages.tree-sitter-grammars.tree-sitter-regex
- python313Packages.tree-sitter-grammars.tree-sitter-rego
- python313Packages.tree-sitter-grammars.tree-sitter-requirements
- python313Packages.tree-sitter-grammars.tree-sitter-rescript
- python313Packages.tree-sitter-grammars.tree-sitter-ripple
- python313Packages.tree-sitter-grammars.tree-sitter-river
- python313Packages.tree-sitter-grammars.tree-sitter-robot
- python313Packages.tree-sitter-grammars.tree-sitter-robots-txt
- python313Packages.tree-sitter-grammars.tree-sitter-ron
- python313Packages.tree-sitter-grammars.tree-sitter-rocq
- python313Packages.tree-sitter-grammars.tree-sitter-rshtml
- python313Packages.tree-sitter-grammars.tree-sitter-rpmspec
- python313Packages.tree-sitter-grammars.tree-sitter-ruby
- python313Packages.tree-sitter-grammars.tree-sitter-rst
- python313Packages.tree-sitter-grammars.tree-sitter-rust
- python313Packages.tree-sitter-grammars.tree-sitter-rust-format-args
- python313Packages.tree-sitter-grammars.tree-sitter-scala
- python313Packages.tree-sitter-grammars.tree-sitter-scfg
- python313Packages.tree-sitter-grammars.tree-sitter-scheme
- python313Packages.tree-sitter-grammars.tree-sitter-scss
- python313Packages.tree-sitter-grammars.tree-sitter-shellcheckrc
- python313Packages.tree-sitter-grammars.tree-sitter-slang
- python313Packages.tree-sitter-grammars.tree-sitter-slint
- python313Packages.tree-sitter-grammars.tree-sitter-slisp
- python313Packages.tree-sitter-grammars.tree-sitter-smali
- python313Packages.tree-sitter-grammars.tree-sitter-smithy
- python313Packages.tree-sitter-grammars.tree-sitter-sml
- python313Packages.tree-sitter-grammars.tree-sitter-snakemake
- python313Packages.tree-sitter-grammars.tree-sitter-solidity
- python313Packages.tree-sitter-grammars.tree-sitter-sourcepawn
- python313Packages.tree-sitter-grammars.tree-sitter-spade
- python313Packages.tree-sitter-grammars.tree-sitter-sparql
- python313Packages.tree-sitter-grammars.tree-sitter-spicedb
- python313Packages.tree-sitter-grammars.tree-sitter-ssh-client-config
- python313Packages.tree-sitter-grammars.tree-sitter-strace
- python313Packages.tree-sitter-grammars.tree-sitter-strictdoc
- python313Packages.tree-sitter-grammars.tree-sitter-styx
- python313Packages.tree-sitter-grammars.tree-sitter-supercollider
- python313Packages.tree-sitter-grammars.tree-sitter-surface
- python313Packages.tree-sitter-grammars.tree-sitter-svelte
- python313Packages.tree-sitter-grammars.tree-sitter-sway
- python313Packages.tree-sitter-grammars.tree-sitter-swift
- python313Packages.tree-sitter-grammars.tree-sitter-systemverilog
- python313Packages.tree-sitter-grammars.tree-sitter-t32
- python313Packages.tree-sitter-grammars.tree-sitter-tablegen
- python313Packages.tree-sitter-grammars.tree-sitter-tact
- python313Packages.tree-sitter-grammars.tree-sitter-talon
- python313Packages.tree-sitter-grammars.tree-sitter-task
- python313Packages.tree-sitter-grammars.tree-sitter-tcl
- python313Packages.tree-sitter-grammars.tree-sitter-teal
- python313Packages.tree-sitter-grammars.tree-sitter-tera
- python313Packages.tree-sitter-grammars.tree-sitter-textproto
- python313Packages.tree-sitter-grammars.tree-sitter-thrift
- python313Packages.tree-sitter-grammars.tree-sitter-tiger
- python313Packages.tree-sitter-grammars.tree-sitter-tlaplus
- python313Packages.tree-sitter-grammars.tree-sitter-todotxt
- python313Packages.tree-sitter-grammars.tree-sitter-tolk
- python313Packages.tree-sitter-grammars.tree-sitter-toml
- python313Packages.tree-sitter-grammars.tree-sitter-tql
- python313Packages.tree-sitter-grammars.tree-sitter-tsq
- python313Packages.tree-sitter-grammars.tree-sitter-tsx
- python313Packages.tree-sitter-grammars.tree-sitter-turtle
- python313Packages.tree-sitter-grammars.tree-sitter-twig
- python313Packages.tree-sitter-grammars.tree-sitter-typescript
- python313Packages.tree-sitter-grammars.tree-sitter-typespec
- python313Packages.tree-sitter-grammars.tree-sitter-typst
- python313Packages.tree-sitter-grammars.tree-sitter-uiua
- python313Packages.tree-sitter-grammars.tree-sitter-ungrammar
- python313Packages.tree-sitter-grammars.tree-sitter-unison
- python313Packages.tree-sitter-grammars.tree-sitter-uxntal
- python313Packages.tree-sitter-grammars.tree-sitter-v
- python313Packages.tree-sitter-grammars.tree-sitter-vala
- python313Packages.tree-sitter-grammars.tree-sitter-vcl
- python313Packages.tree-sitter-grammars.tree-sitter-vento
- python313Packages.tree-sitter-grammars.tree-sitter-verilog
- python313Packages.tree-sitter-grammars.tree-sitter-vhdl
- python313Packages.tree-sitter-grammars.tree-sitter-vhs
- python313Packages.tree-sitter-grammars.tree-sitter-vim
- python313Packages.tree-sitter-grammars.tree-sitter-vue
- python313Packages.tree-sitter-grammars.tree-sitter-wast
- python313Packages.tree-sitter-grammars.tree-sitter-wat
- python313Packages.tree-sitter-grammars.tree-sitter-werk
- python313Packages.tree-sitter-grammars.tree-sitter-wesl
- python313Packages.tree-sitter-grammars.tree-sitter-wgsl
- python313Packages.tree-sitter-grammars.tree-sitter-wikitext
- python313Packages.tree-sitter-grammars.tree-sitter-wing
- python313Packages.tree-sitter-grammars.tree-sitter-wit
- python313Packages.tree-sitter-grammars.tree-sitter-wren
- python313Packages.tree-sitter-grammars.tree-sitter-xit
- python313Packages.tree-sitter-grammars.tree-sitter-xml
- python313Packages.tree-sitter-grammars.tree-sitter-xtc
- python313Packages.tree-sitter-grammars.tree-sitter-yaml
- python313Packages.tree-sitter-grammars.tree-sitter-yang
- python313Packages.tree-sitter-grammars.tree-sitter-yara
- python313Packages.tree-sitter-grammars.tree-sitter-yuck
- python313Packages.tree-sitter-grammars.tree-sitter-zig
- python314Packages.datamodel-code-generator
- python314Packages.compliance-trestle
- python314Packages.keymap-drawer
- python314Packages.nix-manipulator
- python314Packages.tree-sitter-config
- python314Packages.tree-sitter-grammars.tree-sitter-ada
- python314Packages.tree-sitter-grammars.tree-sitter-adl
- python314Packages.tree-sitter-grammars.tree-sitter-agda
- python314Packages.tree-sitter-grammars.tree-sitter-alloy
- python314Packages.tree-sitter-grammars.tree-sitter-amber
- python314Packages.tree-sitter-grammars.tree-sitter-astro
- python314Packages.tree-sitter-grammars.tree-sitter-awk
- python314Packages.tree-sitter-grammars.tree-sitter-bash
- python314Packages.tree-sitter-grammars.tree-sitter-basic
- python314Packages.tree-sitter-grammars.tree-sitter-bass
- python314Packages.tree-sitter-grammars.tree-sitter-beancount
- python314Packages.tree-sitter-grammars.tree-sitter-bibtex
- python314Packages.tree-sitter-grammars.tree-sitter-bicep
- python314Packages.tree-sitter-grammars.tree-sitter-bitbake
- python314Packages.tree-sitter-grammars.tree-sitter-blade
- python314Packages.tree-sitter-grammars.tree-sitter-blueprint
- python314Packages.tree-sitter-grammars.tree-sitter-bqn
- python314Packages.tree-sitter-grammars.tree-sitter-c
- python314Packages.tree-sitter-grammars.tree-sitter-c-sharp
- python314Packages.tree-sitter-grammars.tree-sitter-c3
- python314Packages.tree-sitter-grammars.tree-sitter-caddyfile
- python314Packages.tree-sitter-grammars.tree-sitter-cairo
- python314Packages.tree-sitter-grammars.tree-sitter-capnp
- python314Packages.tree-sitter-grammars.tree-sitter-cel
- python314Packages.tree-sitter-grammars.tree-sitter-chuck
- python314Packages.tree-sitter-grammars.tree-sitter-circom
- python314Packages.tree-sitter-grammars.tree-sitter-clarity
- python314Packages.tree-sitter-grammars.tree-sitter-clojure
- python314Packages.tree-sitter-grammars.tree-sitter-cmake
- python314Packages.tree-sitter-grammars.tree-sitter-comment
- python314Packages.tree-sitter-grammars.tree-sitter-commonlisp
- python314Packages.tree-sitter-grammars.tree-sitter-concerto
- python314Packages.tree-sitter-grammars.tree-sitter-cpon
- python314Packages.tree-sitter-grammars.tree-sitter-cpp
- python314Packages.tree-sitter-grammars.tree-sitter-crystal
- python314Packages.tree-sitter-grammars.tree-sitter-css
- python314Packages.tree-sitter-grammars.tree-sitter-csv
- python314Packages.tree-sitter-grammars.tree-sitter-cuda
- python314Packages.tree-sitter-grammars.tree-sitter-cue
- python314Packages.tree-sitter-grammars.tree-sitter-cylc
- python314Packages.tree-sitter-grammars.tree-sitter-cython
- python314Packages.tree-sitter-grammars.tree-sitter-d
- python314Packages.tree-sitter-grammars.tree-sitter-dart
- python314Packages.tree-sitter-grammars.tree-sitter-dbml
- python314Packages.tree-sitter-grammars.tree-sitter-debian
- python314Packages.tree-sitter-grammars.tree-sitter-devicetree
- python314Packages.tree-sitter-grammars.tree-sitter-dhall
- python314Packages.tree-sitter-grammars.tree-sitter-diff
- python314Packages.tree-sitter-grammars.tree-sitter-djot
- python314Packages.tree-sitter-grammars.tree-sitter-dockerfile
- python314Packages.tree-sitter-grammars.tree-sitter-dot
- python314Packages.tree-sitter-grammars.tree-sitter-doxyfile
- python314Packages.tree-sitter-grammars.tree-sitter-drools
- python314Packages.tree-sitter-grammars.tree-sitter-dtd
- python314Packages.tree-sitter-grammars.tree-sitter-dune
- python314Packages.tree-sitter-grammars.tree-sitter-dunstrc
- python314Packages.tree-sitter-grammars.tree-sitter-earthfile
- python314Packages.tree-sitter-grammars.tree-sitter-ebnf
- python314Packages.tree-sitter-grammars.tree-sitter-edoc
- python314Packages.tree-sitter-grammars.tree-sitter-eex
- python314Packages.tree-sitter-grammars.tree-sitter-eiffel
- python314Packages.tree-sitter-grammars.tree-sitter-elisp
- python314Packages.tree-sitter-grammars.tree-sitter-elixir
- python314Packages.tree-sitter-grammars.tree-sitter-elm
- python314Packages.tree-sitter-grammars.tree-sitter-elvish
- python314Packages.tree-sitter-grammars.tree-sitter-embedded-perl
- python314Packages.tree-sitter-grammars.tree-sitter-embedded-template
- python314Packages.tree-sitter-grammars.tree-sitter-erlang
- python314Packages.tree-sitter-grammars.tree-sitter-esdl
- python314Packages.dspy
- python314Packages.tree-sitter-grammars.tree-sitter-factor
- python314Packages.tree-sitter-grammars.tree-sitter-fennel
- python314Packages.tree-sitter-grammars.tree-sitter-fga
- python314Packages.tree-sitter-grammars.tree-sitter-fidl
- python314Packages.tree-sitter-grammars.tree-sitter-fish
- python314Packages.tree-sitter-grammars.tree-sitter-flatbuffers
- python314Packages.tree-sitter-grammars.tree-sitter-fortran
- python314Packages.tree-sitter-grammars.tree-sitter-forth
- python314Packages.tree-sitter-grammars.tree-sitter-freebasic
- python314Packages.tree-sitter-grammars.tree-sitter-fsharp
- python314Packages.tree-sitter-grammars.tree-sitter-fstar
- python314Packages.tree-sitter-grammars.tree-sitter-gas
- python314Packages.tree-sitter-grammars.tree-sitter-gdscript
- python314Packages.tree-sitter-grammars.tree-sitter-gemini
- python314Packages.tree-sitter-grammars.tree-sitter-gherkin
- python314Packages.tree-sitter-grammars.tree-sitter-ghostty
- python314Packages.tree-sitter-grammars.tree-sitter-git-config
- python314Packages.tree-sitter-grammars.tree-sitter-gitattributes
- python314Packages.tree-sitter-grammars.tree-sitter-git-rebase
- python314Packages.tree-sitter-grammars.tree-sitter-gitcommit
- python314Packages.tree-sitter-grammars.tree-sitter-gitignore
- python314Packages.tree-sitter-grammars.tree-sitter-gleam
- python314Packages.tree-sitter-grammars.tree-sitter-glimmer
- python314Packages.tree-sitter-grammars.tree-sitter-glimmer-javascript
- python314Packages.tree-sitter-grammars.tree-sitter-glimmer-typescript
- python314Packages.tree-sitter-grammars.tree-sitter-glsl
- python314Packages.tree-sitter-grammars.tree-sitter-gn
- python314Packages.tree-sitter-grammars.tree-sitter-gnuplot
- python314Packages.tree-sitter-grammars.tree-sitter-go
- python314Packages.tree-sitter-grammars.tree-sitter-go-format-string
- python314Packages.tree-sitter-grammars.tree-sitter-go-template-helm
- python314Packages.tree-sitter-grammars.tree-sitter-godot-resource
- python314Packages.tree-sitter-grammars.tree-sitter-gomod
- python314Packages.tree-sitter-grammars.tree-sitter-gotmpl
- python314Packages.tree-sitter-grammars.tree-sitter-gowork
- python314Packages.tree-sitter-grammars.tree-sitter-gpr
- python314Packages.tree-sitter-grammars.tree-sitter-gren
- python314Packages.tree-sitter-grammars.tree-sitter-graphql
- python314Packages.tree-sitter-grammars.tree-sitter-groovy
- python314Packages.tree-sitter-grammars.tree-sitter-hare
- python314Packages.tree-sitter-grammars.tree-sitter-haskell
- python314Packages.tree-sitter-grammars.tree-sitter-haskell-literate
- python314Packages.tree-sitter-grammars.tree-sitter-haskell-persistent
- python314Packages.tree-sitter-grammars.tree-sitter-haxe
- python314Packages.tree-sitter-grammars.tree-sitter-hcl
- python314Packages.tree-sitter-grammars.tree-sitter-hdl
- python314Packages.tree-sitter-grammars.tree-sitter-heex
- python314Packages.tree-sitter-grammars.tree-sitter-hledger
- python314Packages.tree-sitter-grammars.tree-sitter-hjson
- python314Packages.tree-sitter-grammars.tree-sitter-hocon
- python314Packages.tree-sitter-grammars.tree-sitter-hoon
- python314Packages.tree-sitter-grammars.tree-sitter-hosts
- python314Packages.tree-sitter-grammars.tree-sitter-html
- python314Packages.tree-sitter-grammars.tree-sitter-htmldjango
- python314Packages.tree-sitter-grammars.tree-sitter-http
- python314Packages.tree-sitter-grammars.tree-sitter-hurl
- python314Packages.tree-sitter-grammars.tree-sitter-iex
- python314Packages.tree-sitter-grammars.tree-sitter-hyprlang
- python314Packages.tree-sitter-grammars.tree-sitter-ini
- python314Packages.tree-sitter-grammars.tree-sitter-ink
- python314Packages.tree-sitter-grammars.tree-sitter-inko
- python314Packages.tree-sitter-grammars.tree-sitter-janet-simple
- python314Packages.tree-sitter-grammars.tree-sitter-javascript
- python314Packages.tree-sitter-grammars.tree-sitter-java
- python314Packages.tree-sitter-grammars.tree-sitter-jjdescription
- python314Packages.tree-sitter-grammars.tree-sitter-jinja2
- python314Packages.tree-sitter-grammars.tree-sitter-jjtemplate
- python314Packages.tree-sitter-grammars.tree-sitter-jjrevset
- python314Packages.tree-sitter-grammars.tree-sitter-jq
- python314Packages.tree-sitter-grammars.tree-sitter-jsdoc
- python314Packages.tree-sitter-grammars.tree-sitter-json
- python314Packages.tree-sitter-grammars.tree-sitter-json5
- python314Packages.tree-sitter-grammars.tree-sitter-jsonnet
- python314Packages.tree-sitter-grammars.tree-sitter-julia
- python314Packages.tree-sitter-grammars.tree-sitter-just
- python314Packages.tree-sitter-grammars.tree-sitter-kcl
- python314Packages.tree-sitter-grammars.tree-sitter-kconfig
- python314Packages.tree-sitter-grammars.tree-sitter-kdl
- python314Packages.tree-sitter-grammars.tree-sitter-koka
- python314Packages.tree-sitter-grammars.tree-sitter-klog
- python314Packages.tree-sitter-grammars.tree-sitter-kotlin
- python314Packages.tree-sitter-grammars.tree-sitter-koto
- python314Packages.tree-sitter-grammars.tree-sitter-latex
- python314Packages.tree-sitter-grammars.tree-sitter-ld
- python314Packages.tree-sitter-grammars.tree-sitter-ldif
- python314Packages.tree-sitter-grammars.tree-sitter-lean
- python314Packages.tree-sitter-grammars.tree-sitter-ledger
- python314Packages.tree-sitter-grammars.tree-sitter-less
- python314Packages.tree-sitter-grammars.tree-sitter-linkerscript
- python314Packages.tree-sitter-grammars.tree-sitter-llvm
- python314Packages.tree-sitter-grammars.tree-sitter-llvm-mir
- python314Packages.tree-sitter-grammars.tree-sitter-log
- python314Packages.tree-sitter-grammars.tree-sitter-lua
- python314Packages.tree-sitter-grammars.tree-sitter-lpf
- python314Packages.tree-sitter-grammars.tree-sitter-luap
- python314Packages.tree-sitter-grammars.tree-sitter-lua-format-string
- python314Packages.tree-sitter-grammars.tree-sitter-luau
- python314Packages.tree-sitter-grammars.tree-sitter-mail
- python314Packages.tree-sitter-grammars.tree-sitter-make
- python314Packages.tree-sitter-grammars.tree-sitter-markdoc
- python314Packages.tree-sitter-grammars.tree-sitter-markdown
- python314Packages.tree-sitter-grammars.tree-sitter-matlab
- python314Packages.tree-sitter-grammars.tree-sitter-markdown-inline
- python314Packages.tree-sitter-grammars.tree-sitter-meson
- python314Packages.tree-sitter-grammars.tree-sitter-mermaid
- python314Packages.tree-sitter-grammars.tree-sitter-mojo
- python314Packages.tree-sitter-grammars.tree-sitter-move
- python314Packages.tree-sitter-grammars.tree-sitter-nasm
- python314Packages.tree-sitter-grammars.tree-sitter-nearley
- python314Packages.tree-sitter-grammars.tree-sitter-netlinx
- python314Packages.tree-sitter-grammars.tree-sitter-nginx
- python314Packages.tree-sitter-grammars.tree-sitter-nickel
- python314Packages.tree-sitter-grammars.tree-sitter-nix
- python314Packages.tree-sitter-grammars.tree-sitter-norg
- python314Packages.tree-sitter-grammars.tree-sitter-nim
- python314Packages.tree-sitter-grammars.tree-sitter-norg-meta
- python314Packages.tree-sitter-grammars.tree-sitter-nu
- python314Packages.tree-sitter-grammars.tree-sitter-objc
- python314Packages.tree-sitter-grammars.tree-sitter-ocaml
- python314Packages.tree-sitter-grammars.tree-sitter-ocaml-interface
- python314Packages.tree-sitter-grammars.tree-sitter-ocamllex
- python314Packages.tree-sitter-grammars.tree-sitter-odin
- python314Packages.tree-sitter-grammars.tree-sitter-ohm
- python314Packages.tree-sitter-grammars.tree-sitter-odoc
- python314Packages.tree-sitter-grammars.tree-sitter-opam
- python314Packages.tree-sitter-grammars.tree-sitter-opencl
- python314Packages.tree-sitter-grammars.tree-sitter-openscad
- python314Packages.tree-sitter-grammars.tree-sitter-org
- python314Packages.tree-sitter-grammars.tree-sitter-org-nvim
- python314Packages.tree-sitter-grammars.tree-sitter-pascal
- python314Packages.tree-sitter-grammars.tree-sitter-passwd
- python314Packages.tree-sitter-grammars.tree-sitter-pem
- python314Packages.tree-sitter-grammars.tree-sitter-penrose
- python314Packages.tree-sitter-grammars.tree-sitter-perl
- python314Packages.tree-sitter-grammars.tree-sitter-pest
- python314Packages.tree-sitter-grammars.tree-sitter-pgn
- python314Packages.tree-sitter-grammars.tree-sitter-php
- python314Packages.tree-sitter-grammars.tree-sitter-phpdoc
- python314Packages.tree-sitter-grammars.tree-sitter-picat
- python314Packages.tree-sitter-grammars.tree-sitter-pkl
- python314Packages.tree-sitter-grammars.tree-sitter-pioasm
- python314Packages.tree-sitter-grammars.tree-sitter-plank
- python314Packages.tree-sitter-grammars.tree-sitter-po
- python314Packages.tree-sitter-grammars.tree-sitter-pod
- python314Packages.tree-sitter-grammars.tree-sitter-ponylang
- python314Packages.tree-sitter-grammars.tree-sitter-powershell
- python314Packages.tree-sitter-grammars.tree-sitter-prisma
- python314Packages.tree-sitter-grammars.tree-sitter-prolog
- python314Packages.tree-sitter-grammars.tree-sitter-proto
- python314Packages.tree-sitter-grammars.tree-sitter-properties
- python314Packages.tree-sitter-grammars.tree-sitter-proverif
- python314Packages.tree-sitter-grammars.tree-sitter-prql
- python314Packages.tree-sitter-grammars.tree-sitter-ptx
- python314Packages.tree-sitter-grammars.tree-sitter-pug
- python314Packages.tree-sitter-grammars.tree-sitter-python
- python314Packages.tree-sitter-grammars.tree-sitter-purescript
- python314Packages.tree-sitter-grammars.tree-sitter-ql
- python314Packages.tree-sitter-grammars.tree-sitter-ql-dbscheme
- python314Packages.tree-sitter-grammars.tree-sitter-query
- python314Packages.tree-sitter-grammars.tree-sitter-qmljs
- python314Packages.tree-sitter-grammars.tree-sitter-quint
- python314Packages.tree-sitter-grammars.tree-sitter-r
- python314Packages.tree-sitter-grammars.tree-sitter-razor
- python314Packages.tree-sitter-grammars.tree-sitter-readline
- python314Packages.tree-sitter-grammars.tree-sitter-regex
- python314Packages.tree-sitter-grammars.tree-sitter-rego
- python314Packages.tree-sitter-grammars.tree-sitter-requirements
- python314Packages.tree-sitter-grammars.tree-sitter-rescript
- python314Packages.tree-sitter-grammars.tree-sitter-ripple
- python314Packages.tree-sitter-grammars.tree-sitter-river
- python314Packages.tree-sitter-grammars.tree-sitter-robot
- python314Packages.tree-sitter-grammars.tree-sitter-robots-txt
- python314Packages.tree-sitter-grammars.tree-sitter-rocq
- python314Packages.tree-sitter-grammars.tree-sitter-ron
- python314Packages.tree-sitter-grammars.tree-sitter-rpmspec
- python314Packages.tree-sitter-grammars.tree-sitter-rshtml
- python314Packages.tree-sitter-grammars.tree-sitter-ruby
- python314Packages.tree-sitter-grammars.tree-sitter-rust
- python314Packages.tree-sitter-grammars.tree-sitter-rst
- python314Packages.tree-sitter-grammars.tree-sitter-rust-format-args
- python314Packages.tree-sitter-grammars.tree-sitter-scala
- python314Packages.tree-sitter-grammars.tree-sitter-scfg
- python314Packages.tree-sitter-grammars.tree-sitter-scheme
- python314Packages.tree-sitter-grammars.tree-sitter-scss
- python314Packages.tree-sitter-grammars.tree-sitter-shellcheckrc
- python314Packages.tree-sitter-grammars.tree-sitter-slang
- python314Packages.tree-sitter-grammars.tree-sitter-slint
- python314Packages.tree-sitter-grammars.tree-sitter-slisp
- python314Packages.tree-sitter-grammars.tree-sitter-smali
- python314Packages.tree-sitter-grammars.tree-sitter-smithy
- python314Packages.tree-sitter-grammars.tree-sitter-sml
- python314Packages.tree-sitter-grammars.tree-sitter-solidity
- python314Packages.tree-sitter-grammars.tree-sitter-snakemake
- python314Packages.tree-sitter-grammars.tree-sitter-sourcepawn
- python314Packages.tree-sitter-grammars.tree-sitter-spade
- python314Packages.tree-sitter-grammars.tree-sitter-sparql
- python314Packages.tree-sitter-grammars.tree-sitter-spicedb
- python314Packages.tree-sitter-grammars.tree-sitter-strace
- python314Packages.tree-sitter-grammars.tree-sitter-ssh-client-config
- python314Packages.tree-sitter-grammars.tree-sitter-strictdoc
- python314Packages.tree-sitter-grammars.tree-sitter-styx
- python314Packages.tree-sitter-grammars.tree-sitter-surface
- python314Packages.tree-sitter-grammars.tree-sitter-supercollider
- python314Packages.tree-sitter-grammars.tree-sitter-svelte
- python314Packages.tree-sitter-grammars.tree-sitter-sway
- python314Packages.tree-sitter-grammars.tree-sitter-swift
- python314Packages.tree-sitter-grammars.tree-sitter-systemverilog
- python314Packages.tree-sitter-grammars.tree-sitter-tablegen
- python314Packages.tree-sitter-grammars.tree-sitter-t32
- python314Packages.tree-sitter-grammars.tree-sitter-tact
- python314Packages.tree-sitter-grammars.tree-sitter-talon
- python314Packages.tree-sitter-grammars.tree-sitter-tcl
- python314Packages.tree-sitter-grammars.tree-sitter-task
- python314Packages.tree-sitter-grammars.tree-sitter-tera
- python314Packages.tree-sitter-grammars.tree-sitter-teal
- python314Packages.tree-sitter-grammars.tree-sitter-textproto
- python314Packages.tree-sitter-grammars.tree-sitter-thrift
- python314Packages.tree-sitter-grammars.tree-sitter-tiger
- python314Packages.tree-sitter-grammars.tree-sitter-tlaplus
- python314Packages.tree-sitter-grammars.tree-sitter-todotxt
- python314Packages.tree-sitter-grammars.tree-sitter-tolk
- python314Packages.tree-sitter-grammars.tree-sitter-tql
- python314Packages.tree-sitter-grammars.tree-sitter-toml
- python314Packages.tree-sitter-grammars.tree-sitter-tsq
- python314Packages.tree-sitter-grammars.tree-sitter-tsx
- python314Packages.tree-sitter-grammars.tree-sitter-twig
- python314Packages.tree-sitter-grammars.tree-sitter-turtle
- python314Packages.tree-sitter-grammars.tree-sitter-typescript
- python314Packages.tree-sitter-grammars.tree-sitter-typespec
- python314Packages.tree-sitter-grammars.tree-sitter-typst
- python314Packages.tree-sitter-grammars.tree-sitter-uiua
- python314Packages.tree-sitter-grammars.tree-sitter-ungrammar
- python314Packages.tree-sitter-grammars.tree-sitter-unison
- python314Packages.tree-sitter-grammars.tree-sitter-uxntal
- python314Packages.tree-sitter-grammars.tree-sitter-v
- python314Packages.tree-sitter-grammars.tree-sitter-vala
- python314Packages.tree-sitter-grammars.tree-sitter-vcl
- python314Packages.tree-sitter-grammars.tree-sitter-verilog
- python314Packages.tree-sitter-grammars.tree-sitter-vento
- python314Packages.tree-sitter-grammars.tree-sitter-vhdl
- python314Packages.tree-sitter-grammars.tree-sitter-vhs
- python314Packages.tree-sitter-grammars.tree-sitter-vim
- python314Packages.tree-sitter-grammars.tree-sitter-vue
- python314Packages.tree-sitter-grammars.tree-sitter-wast
- python314Packages.tree-sitter-grammars.tree-sitter-wat
- python314Packages.tree-sitter-grammars.tree-sitter-werk
- python314Packages.tree-sitter-grammars.tree-sitter-wesl
- python314Packages.tree-sitter-grammars.tree-sitter-wgsl
- python314Packages.tree-sitter-grammars.tree-sitter-wikitext
- python314Packages.tree-sitter-grammars.tree-sitter-wing
- python314Packages.tree-sitter-grammars.tree-sitter-wit
- python314Packages.tree-sitter-grammars.tree-sitter-wren
- python314Packages.tree-sitter-grammars.tree-sitter-xit
- python314Packages.tree-sitter-grammars.tree-sitter-xml
- python314Packages.tree-sitter-grammars.tree-sitter-xtc
- python314Packages.tree-sitter-grammars.tree-sitter-yaml
- python314Packages.tree-sitter-grammars.tree-sitter-yang
- python314Packages.tree-sitter-grammars.tree-sitter-yara
- python314Packages.tree-sitter-grammars.tree-sitter-zig
- python314Packages.tree-sitter-grammars.tree-sitter-yuck
- strictdoc

---

Error logs: `x86_64-linux`

datamodel-code-generator
<pre>Or, if the new output is intended everywhere: pytest &#x27;tests/main/jsonschema/test_root_model_type_alias_map_roots.py::test_keep_root_model_bases_of_fieldless_children[chain_closed-typed_dict]&#x27; --inline-snapshot=fix &amp;&amp; git add -A tests
Or, to restore the stored file: git checkout HEAD -- tests/data/expected/main/jsonschema/root_model_type_alias_map_roots/keep_root_model_bases_of_fieldless_children[chain_closed-typed_dict].outcomes.txt
dcg-expected-fix: eNrtlMGOmzAQhl/F4pLLloSQ0CRS+wZ9gu3KGsbD4o2xER6q0CjvXg/ZVN1Vu1WlPfaChs/259/WwDlrADlmB3XO+onb4FOZlXmxye5U1oShA2YaBNajdWy98NoBHoWtq3ybF4JsDAML2uWrK+kdsAgEOuvH0wwnA54tzovzosznfVo6WiFzzdyf1j/Hi+widqbZwxQ5LjuwfvkUg4/YUgdLoXoIgXUXDDnNU08anIWoO+jnkZj30+EwTzwS9b/OriFS1KHRjSVnHMWosbXODOTvsU1baXQhkvkgWqONRX6QoA5qchLqdZy/JFm+R4A8jIyho5jziSWNsY/pcBJnX+1rQ021gXrToKmaj6sKsYB1g8V+t8WSyi1iU1RQ7zaAJa7LsqaiKMrtCmsqxfYN3EgiSyIYHX/1XySqStwaRV3Pk7qGUo6gOShApJ7T63lx5Vr4IrXV5aIgKgl9k1h/1QRP6kivRAM9ESbRQdGJB9Cpg2prDPk/rR69oUHBzdKlyY5eBAo9+TfivNTJ5N9JEnr7NNwONCvivzhCzzb4/9f7fDULSM/FafEe13xz3alFLdUkFUr1/YVf+h0djOkjTB1///wb/Pwp/XvW2cPlB5udx4A=
@@ -1,12 +1,12 @@
 default
 Model valid empty closed leaf: accepted {&#x27;closed_leaf&#x27;: {}} as dict
 Model invalid one key closed leaf: rejected: extra_forbidden
-Model invalid one key under a closed middle: rejected: extra_forbidden
+Model invalid one key under a closed middle: accepted {&#x27;open_leaf&#x27;: {}} as dict
 Model valid one key open middle: accepted {&#x27;mid&#x27;: {}} as dict
 Model invalid three keys open middle: accepted {&#x27;mid&#x27;: {}} as dict
 option
 Model valid empty closed leaf: accepted {&#x27;closed_leaf&#x27;: {}} as dict
 Model invalid one key closed leaf: rejected: extra_forbidden
-Model invalid one key under a closed middle: rejected: extra_forbidden
+Model invalid one key under a closed middle: accepted {&#x27;open_leaf&#x27;: {}} as dict
 Model valid one key open middle: accepted {&#x27;mid&#x27;: {&#x27;a&#x27;: &#x27;x&#x27;}} as dict
 Model invalid three keys open middle: accepted {&#x27;mid&#x27;: {&#x27;a&#x27;: &#x27;x&#x27;, &#x27;b&#x27;: &#x27;y&#x27;, &#x27;c&#x27;: &#x27;z&#x27;}} as dict
FAILED tests/main/openapi/test_type_statement_forward_references.py::test_type_statement_forward_references[native_deferred-msgspec.Struct] - NameError: name &#x27;Chain&#x27; is not defined
========== 26 failed, 46350 passed, 541 skipped in 6695.25s (1:51:35) ==========</pre>

python313Packages.datamodel-code-generator
<pre>Fix, if pytest &#x27;tests/main/jsonschema/test_root_model_type_alias_map_roots.py::test_keep_root_model_bases_of_fieldless_children[chain_closed-typed_dict]&#x27; passes on your machine (stores this output for the class python&gt;=3.12 only; other classes keep their stored files): python scripts/fix_expected.py --apply &#x27;eNrtlMGOmzAQhl/F4pLLloSQ0CRS+wZ9gu3KGsbD4o2xER6q0CjvXg/ZVN1Vu1WlPfaChs/259/G+Jw1gByzgzpn/cRt8KnMyrwoszuVNWHogJkGgfVoHVsvvHaAR2HrKt/mhSAbw8CCdvnqSnoHLAKBzvrxNMPJgGeL8+A0S74R2tLRCplr5v60/tleZBexM80epshx2YH1y6cYfMSWOlgK1UMIrLtgyGmeetLgLETdQT+3xLyfDoe545Go/7V3DZGiDo1uLDnjKEaNrXVmIH+PbZpKowuRzAfRGm0s8oMEdVCTk1Cv4/wlyfI9AuRhZAwdxZxPLGmMfUyLkzj7al8baqoN1JsGTdV8XFWIBawbLPa7LZZUbhGbooJ6twEscV2WNRVFUW5XWNP84b+BG0lkSQSj46/+i0RViVujqOt5UtdQyhE0BwWI1HN6PS+uXAtfpGN1uSiISkLfJNZfNcGTOtIr0UBPhEl0UHTiAXQ6QbU1hvyfRo/e0KDgZulSZ0cvAoWe/BtxXuqk8+8kCb29Gm4HmhXxXxyhZxv8/+193poFpOfitHiPbb657tSilmqSCqX6/sIv5x0djOknTCf+/vka/Pwp3T3r7OHyA5aUx38=&#x27; &amp;&amp; git add -A tests
Or, if the new output is intended everywhere: pytest &#x27;tests/main/jsonschema/test_root_model_type_alias_map_roots.py::test_keep_root_model_bases_of_fieldless_children[chain_closed-typed_dict]&#x27; --inline-snapshot=fix &amp;&amp; git add -A tests
Or, to restore the stored file: git checkout HEAD -- tests/data/expected/main/jsonschema/root_model_type_alias_map_roots/keep_root_model_bases_of_fieldless_children[chain_closed-typed_dict].outcomes.txt
dcg-expected-fix: eNrtlMGOmzAQhl/F4pLLloSQ0CRS+wZ9gu3KGsbD4o2xER6q0CjvXg/ZVN1Vu1WlPfaChs/259/G+Jw1gByzgzpn/cRt8KnMyrwoszuVNWHogJkGgfVoHVsvvHaAR2HrKt/mhSAbw8CCdvnqSnoHLAKBzvrxNMPJgGeL8+A0S74R2tLRCplr5v60/tleZBexM80epshx2YH1y6cYfMSWOlgK1UMIrLtgyGmeetLgLETdQT+3xLyfDoe545Go/7V3DZGiDo1uLDnjKEaNrXVmIH+PbZpKowuRzAfRGm0s8oMEdVCTk1Cv4/wlyfI9AuRhZAwdxZxPLGmMfUyLkzj7al8baqoN1JsGTdV8XFWIBawbLPa7LZZUbhGbooJ6twEscV2WNRVFUW5XWNP84b+BG0lkSQSj46/+i0RViVujqOt5UtdQyhE0BwWI1HN6PS+uXAtfpGN1uSiISkLfJNZfNcGTOtIr0UBPhEl0UHTiAXQ6QbU1hvyfRo/e0KDgZulSZ0cvAoWe/BtxXuqk8+8kCb29Gm4HmhXxXxyhZxv8/+193poFpOfitHiPbb657tSilmqSCqX6/sIv5x0djOknTCf+/vka/Pwp3T3r7OHyA5aUx38=
@@ -1,12 +1,12 @@
 default
 Model valid empty closed leaf: accepted {&#x27;closed_leaf&#x27;: {}} as dict
 Model invalid one key closed leaf: rejected: extra_forbidden
-Model invalid one key under a closed middle: rejected: extra_forbidden
+Model invalid one key under a closed middle: accepted {&#x27;open_leaf&#x27;: {}} as dict
 Model valid one key open middle: accepted {&#x27;mid&#x27;: {}} as dict
 Model invalid three keys open middle: accepted {&#x27;mid&#x27;: {}} as dict
 option
 Model valid empty closed leaf: accepted {&#x27;closed_leaf&#x27;: {}} as dict
 Model invalid one key closed leaf: rejected: extra_forbidden
-Model invalid one key under a closed middle: rejected: extra_forbidden
+Model invalid one key under a closed middle: accepted {&#x27;open_leaf&#x27;: {}} as dict
 Model valid one key open middle: accepted {&#x27;mid&#x27;: {&#x27;a&#x27;: &#x27;x&#x27;}} as dict
 Model invalid three keys open middle: accepted {&#x27;mid&#x27;: {&#x27;a&#x27;: &#x27;x&#x27;, &#x27;b&#x27;: &#x27;y&#x27;, &#x27;c&#x27;: &#x27;z&#x27;}} as dict
========== 25 failed, 46321 passed, 571 skipped in 6962.52s (1:56:02) ==========</pre>

python314Packages.datamodel-code-generator
<pre>Or, if the new output is intended everywhere: pytest &#x27;tests/main/jsonschema/test_root_model_type_alias_map_roots.py::test_keep_root_model_bases_of_fieldless_children[chain_closed-typed_dict]&#x27; --inline-snapshot=fix &amp;&amp; git add -A tests
Or, to restore the stored file: git checkout HEAD -- tests/data/expected/main/jsonschema/root_model_type_alias_map_roots/keep_root_model_bases_of_fieldless_children[chain_closed-typed_dict].outcomes.txt
dcg-expected-fix: eNrtlMGOmzAQhl/F4pLLloSQ0CRS+wZ9gu3KGsbD4o2xER6q0CjvXg/ZVN1Vu1WlPfaChs/259/WwDlrADlmB3XO+onb4FOZlXmxye5U1oShA2YaBNajdWy98NoBHoWtq3ybF4JsDAML2uWrK+kdsAgEOuvH0wwnA54tzovzosznfVo6WiFzzdyf1j/Hi+widqbZwxQ5LjuwfvkUg4/YUgdLoXoIgXUXDDnNU08anIWoO+jnkZj30+EwTzwS9b/OriFS1KHRjSVnHMWosbXODOTvsU1baXQhkvkgWqONRX6QoA5qchLqdZy/JFm+R4A8jIyho5jziSWNsY/pcBJnX+1rQ021gXrToKmaj6sKsYB1g8V+t8WSyi1iU1RQ7zaAJa7LsqaiKMrtCmsqxfYN3EgiSyIYHX/1XySqStwaRV3Pk7qGUo6gOShApJ7T63lx5Vr4IrXV5aIgKgl9k1h/1QRP6kivRAM9ESbRQdGJB9Cpg2prDPk/rR69oUHBzdKlyY5eBAo9+TfivNTJ5N9JEnr7NNwONCvivzhCzzb4/9f7fDULSM/FafEe13xz3alFLdUkFUr1/YVf+h0djOkjTB1///wb/Pwp/XvW2cPlB5udx4A=
@@ -1,12 +1,12 @@
 default
 Model valid empty closed leaf: accepted {&#x27;closed_leaf&#x27;: {}} as dict
 Model invalid one key closed leaf: rejected: extra_forbidden
-Model invalid one key under a closed middle: rejected: extra_forbidden
+Model invalid one key under a closed middle: accepted {&#x27;open_leaf&#x27;: {}} as dict
 Model valid one key open middle: accepted {&#x27;mid&#x27;: {}} as dict
 Model invalid three keys open middle: accepted {&#x27;mid&#x27;: {}} as dict
 option
 Model valid empty closed leaf: accepted {&#x27;closed_leaf&#x27;: {}} as dict
 Model invalid one key closed leaf: rejected: extra_forbidden
-Model invalid one key under a closed middle: rejected: extra_forbidden
+Model invalid one key under a closed middle: accepted {&#x27;open_leaf&#x27;: {}} as dict
 Model valid one key open middle: accepted {&#x27;mid&#x27;: {&#x27;a&#x27;: &#x27;x&#x27;}} as dict
 Model invalid three keys open middle: accepted {&#x27;mid&#x27;: {&#x27;a&#x27;: &#x27;x&#x27;, &#x27;b&#x27;: &#x27;y&#x27;, &#x27;c&#x27;: &#x27;z&#x27;}} as dict
FAILED tests/main/openapi/test_type_statement_forward_references.py::test_type_statement_forward_references[native_deferred-msgspec.Struct] - NameError: name &#x27;Chain&#x27; is not defined
========== 26 failed, 46350 passed, 541 skipped in 6577.76s (1:49:37) ==========</pre>
