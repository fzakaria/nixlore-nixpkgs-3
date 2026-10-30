From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.svglib: 2.2.0 -> 2.6.0
Date: Fri, 30 Oct 2026 08:45:11 +0000
Message-ID: <579917.c6518758404@nixpkgs.nixlore.dev>
In-Reply-To: <579917@nixpkgs.nixlore.dev>
References: <579917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579917#issuecomment-6518758404
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030084511.yo5xabElMjb6yU6hQcPDzL0Zv_e4uEEYZdW6M8qinos@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579917`
Commit: [`909b9a52c14233b5b0067c7e74e1dbed104e43ff`](https://github.com/NixOS/nixpkgs/commit/909b9a52c14233b5b0067c7e74e1dbed104e43ff) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/909b9a52c14233b5b0067c7e74e1dbed104e43ff..pull/579917/head))
Merge: [`76af95396f0e5120153d64e9f7f089d2e5a43f9c`](https://github.com/NixOS/nixpkgs/commit/76af95396f0e5120153d64e9f7f089d2e5a43f9c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41021782109/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rpkda248lr4pjmdl6dpgq9fg0n6qpd20-lasuite-docs-5.7.0-dist \
  /nix/store/njbkpsw991p95zhyjfw5g9fzdz86pp9i-sasview-6.1.1 \
  /nix/store/ln1jj1c25cir4vvxkv6b54wh2b37y5a3-sasview-6.1.1-dist \
  /nix/store/7xjbzq511p0505wf6fj47dm6zm4v93zi-python3.13-svglib-2.3.2-dist \
  /nix/store/nsfy0alsxcvrwv70d1b4s3vl035kkj58-python3.14-svglib-2.3.2-dist \
  /nix/store/3ci9zj1qf482jgw7rkhzwfaca61g900y-lasuite-drive-0.19.0-dist \
  /nix/store/xnvhwj5b605sz9schc9qv91s9m7kkx00-maigret-0.6.6 \
  /nix/store/a69ls9d9izwfjgg8cnw53bf9k6qjdr78-python3.14-xhtml2pdf-0.2.17-dist \
  /nix/store/1brz0hz1msxlhak74mfxr1mccfj2sl1g-python3.13-easy-thumbnails-2.10.1-dist \
  /nix/store/yd8872hxl88g60yxlrrldy0cnpqxhp2a-lasuite-drive-0.19.0 \
  /nix/store/ff1rlcvkvj9xipwiw59arly88j9s4drz-lasuite-meet-1.36.3 \
  /nix/store/2lkp7i6an9hxaarn6x89w01h04p3rjz3-python3.13-xhtml2pdf-0.2.17-dist \
  /nix/store/9rp7dq2ssjgx0js55a14dwvyw7nlwpn5-python3.14-xhtml2pdf-0.2.17 \
  /nix/store/5r5l9laqahh9yfk2a24k097ypjiqq6j1-maigret-0.6.6-dist \
  /nix/store/5ixhzil5l3k0g4ncgz59if9h2p8jvagf-python3.14-easy-thumbnails-2.10.1 \
  /nix/store/5z77l0jwwfc3c16dll4d1a8whg5wki1v-python3.13-xhtml2pdf-0.2.17 \
  /nix/store/9dbzchjb0z33crrjqfwk5jljwn8isc0j-python3.14-easy-thumbnails-2.10.1-dist \
  /nix/store/6hx8g5wq2qv1vwbw1plk927cjagzw7dr-lasuite-docs-5.7.0 \
  /nix/store/y4h3r1ncyikv5mklr4fvmwhxalfkndrn-python3.13-svglib-2.3.2 \
  /nix/store/kgfaii9q1mhz04g9sxsvifbglv4l6p0r-lasuite-meet-1.36.3-dist \
  /nix/store/w1r59xc2k0hqj71b93a27dh315c7cc61-python3.14-svglib-2.3.2 \
  /nix/store/admszz73q5dy2x7h4yzi4p1i5vxp36gw-python3.13-easy-thumbnails-2.10.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7h8zk70jh70yn4xqrrkr4pvpa45yh86q-lasuite-meet-1.36.3-dist \
  /nix/store/3wvkadgby3jrz06cvyf6f8892n7a7r5b-lasuite-docs-5.7.0 \
  /nix/store/9kjx3gh4p507d9hc1s6jcs470ilvy2cv-python3.14-easy-thumbnails-2.10.1-dist \
  /nix/store/q6zpjk6ycba5r0njcccpgzbgjxsldw22-python3.13-easy-thumbnails-2.10.1 \
  /nix/store/lm408yj6i0h91d586v9276p1y01k5ciq-maigret-0.6.6 \
  /nix/store/jw3n3w3dkkr0x6jhvq8p4x5vfccf9ya9-python3.14-svglib-2.3.2 \
  /nix/store/4hklbnim8sbqw8g6z3m9ilr8516yg8sj-lasuite-docs-5.7.0-dist \
  /nix/store/h54ya4rgmbm5rx68kpfnvrx35a4vbfs0-python3.13-svglib-2.3.2-dist \
  /nix/store/60zm13dbnr12p5bw6jbnasg4l8mw9lfg-python3.14-xhtml2pdf-0.2.17 \
  /nix/store/pcfwcmzahjyfm7n8qrs140xnmc7qqa67-python3.13-xhtml2pdf-0.2.17-dist \
  /nix/store/r61ml8xf3ci29jaa9gd9i9vmmyafi0p1-python3.14-svglib-2.3.2-dist \
  /nix/store/chgj0b2hvczf7di6zdpbxn9pi0l3svi4-lasuite-meet-1.36.3 \
  /nix/store/9h54kgx6045xri656c05wqvmzdmxa9rz-python3.14-easy-thumbnails-2.10.1 \
  /nix/store/ld7rdq55189jaqv5sq54dbbfi0h2png9-maigret-0.6.6-dist \
  /nix/store/lbkh9z5bd7acppzsb1cx00h30pby2z8w-python3.13-xhtml2pdf-0.2.17 \
  /nix/store/jfl3zkchc67k97c7g63d22g1mylacs58-sasview-6.1.1-dist \
  /nix/store/kkzvk5c3ds2y9j6fwcwikprxa430vnb4-lasuite-drive-0.19.0-dist \
  /nix/store/m60sm3jwvjakra6s3z3xz0llljrswm2h-python3.13-easy-thumbnails-2.10.1-dist \
  /nix/store/s4mvqb84991j9rwj8b8chahr6ijwpilh-python3.13-svglib-2.3.2 \
  /nix/store/4jr0l01795prlam6n3c056q2nwwnqaha-sasview-6.1.1 \
  /nix/store/7pywc18xfwk44gq99pf7sh90rysap8rv-lasuite-drive-0.19.0 \
  /nix/store/ihrqqs2v3c0ar0inh1jy05zbysrwwmdx-python3.14-xhtml2pdf-0.2.17-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pnyngkx9vvwcwnbyz6r596frbc9isvmc-python3.14-easy-thumbnails-2.10.1-dist \
  /nix/store/46fnhvn7z6zzb6ky3fz8fwyjzc2icqvi-python3.14-svglib-2.3.2-dist \
  /nix/store/dxfn27sphv2hypvrwwr411ag7rlr16vl-python3.13-svglib-2.3.2-dist \
  /nix/store/d75q4z8wqgmfxqfw2mvb9nxrad0ivyr7-python3.13-easy-thumbnails-2.10.1 \
  /nix/store/r6qzlc7p3x0d366542wksp78bx75pxsa-python3.14-easy-thumbnails-2.10.1 \
  /nix/store/v4p161a2rfgkahhqb514r7msb4s187cg-python3.14-svglib-2.3.2 \
  /nix/store/n5sx96br467gz02l4h1lwj396205mds9-python3.13-svglib-2.3.2 \
  /nix/store/mxwaqls9cvw5528z6g9lhy8wjhbc5qh3-python3.13-easy-thumbnails-2.10.1-dist
```
---
### `x86_64-linux`

  :x: 7 packages failed to build:

- froide-govplan
- froide
- python313Packages.rmrl
- python314Packages.django-filer
- python314Packages.rmrl
- rmfuse
- python313Packages.django-filer

  :white_check_mark: 11 packages built:

- lasuite-docs
- maigret
- lasuite-drive
- lasuite-meet
- python313Packages.svglib
- python313Packages.easy-thumbnails
- python313Packages.xhtml2pdf
- python314Packages.svglib
- python314Packages.easy-thumbnails
- python314Packages.xhtml2pdf
- sasview

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- froide-govplan
- froide
- python313Packages.rmrl
- python314Packages.django-filer
- python314Packages.rmrl
- rmfuse
- python313Packages.django-filer

  :white_check_mark: 11 packages built:

- lasuite-docs
- maigret
- lasuite-meet
- lasuite-drive
- python313Packages.svglib
- python313Packages.xhtml2pdf
- python314Packages.easy-thumbnails
- python314Packages.svglib
- python314Packages.xhtml2pdf
- python313Packages.easy-thumbnails
- sasview

---
### `aarch64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- froide-govplan
- python313Packages.django-filer
- python313Packages.rmrl
- python314Packages.django-filer
- python314Packages.rmrl

  :white_check_mark: 4 packages built:

- python313Packages.easy-thumbnails
- python313Packages.svglib
- python314Packages.easy-thumbnails
- python314Packages.svglib
