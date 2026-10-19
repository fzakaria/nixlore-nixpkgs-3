From: "PandapipBot" <PandapipBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plover_5: 5.4.0 -> 5.4.3
Date: Mon, 19 Oct 2026 03:29:20 +0000
Message-ID: <556961.c6259019445@nixpkgs.nixlore.dev>
In-Reply-To: <556961@nixpkgs.nixlore.dev>
References: <556961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556961#issuecomment-6259019445
X-GitHub-Login: PandapipBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261019032920.eZey-2T7iIw9oAAe39icIvLd1W4yp2SOjAfxNCQi1as@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 556961`
Commit: [`922469c463874598705b9c65876d975c0d410dd7`](https://github.com/NixOS/nixpkgs/commit/922469c463874598705b9c65876d975c0d410dd7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/922469c463874598705b9c65876d975c0d410dd7..pull/556961/head))
Merge: [`e65d7eb4391cbe5115e8f79b6e6e772a76558c0c`](https://github.com/NixOS/nixpkgs/commit/e65d7eb4391cbe5115e8f79b6e6e772a76558c0c)

Logs: https://github.com/PandapipBot/nixpkgs-review-gha/actions/runs/39191748457/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/rkgfmbbl22fnx6bbv5hqvqdyjmnfcxab-python3.13-plover-last-translation-0.0.2 \
  /nix/store/cz863w2rmnp87jci1q375plgpz7ybpr0-python3.14-plover-lapwing-aio-1.5.0 \
  /nix/store/rk7sqcva5bgqihfhjx96yqj2f7hvz1qf-python3.13-plover-dict-commands-0.2.5 \
  /nix/store/gsnmad5ncq5fcxmn54w4p76p7qck58km-python3.14-plover-modal-dictionary-0.0.3-dist \
  /nix/store/9irkl40gwisfv1siyd3nk7hp0w6lwcbq-python3.13-plover-lapwing-aio-1.5.0-dist \
  /nix/store/w3iz10a7ib00z6ldcyz67h0c55zp7nkl-python3.14-plover-python-dictionary-1.2.1-dist \
  /nix/store/sf3si3gjsy8wab55bbziwfw2sp7jxhm3-python3.13-plover-stitching-0.1.0 \
  /nix/store/rfdvhiqq99rf7r6ws0cg0iin1x2kf2dd-python3.14-plover-last-translation-0.0.2 \
  /nix/store/89ljnnw3lv630hqhzwdshnpqrk5z9h2b-python3.14-plover-5.4.2-dist \
  /nix/store/i4xpgq8bjfmafpxzbra55nhl6sl5avqi-python3.13-plover-5.4.2-dist \
  /nix/store/nc7r27jzri45dggq5i7bgajqnh41nx0j-python3.13-plover-python-dictionary-1.2.1-dist \
  /nix/store/ibhq5aliz970s6fhl5xnl2zdf6aiw66f-python3.14-plover-last-translation-0.0.2-dist \
  /nix/store/xkisghqlzby8kdb3b56g1sa8nz9gr0gp-python3.14-plover-stitching-0.1.0-dist \
  /nix/store/b6iph5dx11xbzh0w03kndfkbm5vi5cyd-python3.14-plover-lapwing-aio-1.5.0-dist \
  /nix/store/acydadn4k85ir0p1pffv9wqqiy2fzv7x-python3.14-plover-dict-commands-0.2.5 \
  /nix/store/i8b2s1za11k1mass6rsar6yd0s3x036q-python3.13-plover-last-translation-0.0.2-dist \
  /nix/store/nwgfyq231bqfq4hv5zz3qq2y1y3wrjkp-python3.13-plover-dict-commands-0.2.5-dist \
  /nix/store/5m57k8i8bmdx25yd2wcmmqx0a2z6624r-python3.14-plover-5.4.2 \
  /nix/store/4rjgpbafkqv5y57w2fff5k8ycsc7n8ms-python3.14-plover-modal-dictionary-0.0.3 \
  /nix/store/p6vqn4bqbwwvrih9xxqahxb8grli1kz4-python3.13-plover-stitching-0.1.0-dist \
  /nix/store/xxsw1v19p1069r1prqcs118lqc802hqa-python3.13-plover-lapwing-aio-1.5.0 \
  /nix/store/2m6a1ir1mspz91mz5aghwl6f7spgf2ff-python3.13-plover-modal-dictionary-0.0.3-dist \
  /nix/store/jqhksmnyqnhqjjsh8cyc0zd9ykvgakdv-python3.14-plover-5.4.2-dist \
  /nix/store/60jrn17f04923jxb0pm9ygkwizg5xwlb-python3.14-plover-python-dictionary-1.2.1 \
  /nix/store/ss4nyl5m3bmb2h9dhyc5314gfjmcvv4p-python3.13-plover-modal-dictionary-0.0.3 \
  /nix/store/n5yk8z9kxnkw9a5hmk1fkdxnj8rxz8l8-python3.14-plover-dict-commands-0.2.5-dist \
  /nix/store/nfalvib78dn8jv63ljr7jjj1wx78x8cd-python3.13-plover-python-dictionary-1.2.1 \
  /nix/store/ykbh38yv4sbr07axkncx5b6gxvllbm6c-python3.13-plover-5.4.2 \
  /nix/store/hiralwimdgww9xpih3gx4d9l7hx61awy-python3.14-plover-stitching-0.1.0 \
  /nix/store/sxfflwczc7zwjlv8ba27nwkkipk3j863-python3.14-plover-5.4.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/x76rfgrzfz8c60zxzz6j5dscydzgjqq9-python3.13-plover-modal-dictionary-0.0.3 \
  /nix/store/gc8y7h8mn4sz16hc3yvgawp3rh0bjzkv-python3.13-plover-lapwing-aio-1.5.0 \
  /nix/store/18jp6l5d0y8gqfnx0bi9w1jr7hw38h7y-python3.13-plover-stitching-0.1.0-dist \
  /nix/store/iax2lwi31fpgkk1j2kwjxwdriyy5dvf8-python3.14-plover-python-dictionary-1.2.1 \
  /nix/store/6c88bs4fq6zv37312f8wyxifsv2pxys4-python3.13-plover-stitching-0.1.0 \
  /nix/store/z76awsijm80jrz1pis3kyi1yv34jdpxs-python3.14-plover-python-dictionary-1.2.1-dist \
  /nix/store/kh2frjs51g4zb3l9gy0zvhmgzmjmws8s-python3.14-plover-last-translation-0.0.2 \
  /nix/store/q7282i5b7i88n4sjvvsvgzajvjjirlm2-python3.14-plover-dict-commands-0.2.5-dist \
  /nix/store/drh6b4fallhm1gqmg6cszjhc9pddcxkw-python3.13-plover-lapwing-aio-1.5.0-dist \
  /nix/store/y1pcrqm1ybyqlfyfvj5kj3a9hny09lyd-python3.13-plover-python-dictionary-1.2.1 \
  /nix/store/694vg3dh1z6dgm8dc86k8q42d2z8z57b-python3.14-plover-stitching-0.1.0 \
  /nix/store/mj9v7vykjlvd2k204472cn3amql8ip42-python3.14-plover-5.4.2-dist \
  /nix/store/jxxd5wyqghzcw5lbv1hk1z51mrf28c1l-python3.13-plover-5.4.2 \
  /nix/store/rq26c4amml5vh9shd2r4v5604lrcn7kn-python3.14-plover-lapwing-aio-1.5.0 \
  /nix/store/lxahgj3bvp3am1w4c6z1rmrijym7qc3v-python3.14-plover-modal-dictionary-0.0.3-dist \
  /nix/store/knr85ik34vvyxha5ybwcp58r44bja7ix-python3.14-plover-last-translation-0.0.2-dist \
  /nix/store/iybjw4pdc4zdsng1wligxi5xk44y4nmz-python3.14-plover-dict-commands-0.2.5 \
  /nix/store/42d283qjx2sr4d3wgj3x056h7g04zqdl-python3.14-plover-modal-dictionary-0.0.3 \
  /nix/store/qphw09dqlvbcsdwxk6mcdffbpxknw3gj-python3.13-plover-dict-commands-0.2.5 \
  /nix/store/lwg0l9rb3h41gqdsvfda47ky3ymxcias-python3.14-plover-5.4.2-dist \
  /nix/store/m2pykm2567nbkwfq6fgdyb12x3b97g46-python3.14-plover-lapwing-aio-1.5.0-dist \
  /nix/store/rckpw3qkywr7fwnsl8gcjkmvxz2gbc6s-python3.13-plover-python-dictionary-1.2.1-dist \
  /nix/store/2y07dnjgy44zdy2lsc21019kjn7fcy0d-python3.13-plover-dict-commands-0.2.5-dist \
  /nix/store/47igwsjimcnmrq9mb6j46mq32kzpvz1d-python3.13-plover-last-translation-0.0.2-dist \
  /nix/store/6qz1ahqc8bdsq5bvd7bljil8hl8dgwg2-python3.13-plover-last-translation-0.0.2 \
  /nix/store/lq4sk72ld8cgix1ypvw38arz003v4ica-python3.14-plover-stitching-0.1.0-dist \
  /nix/store/agkfy3zkq5yvjdq2c41z5x978zqvpmib-python3.13-plover-5.4.2-dist \
  /nix/store/3qypckscnac3k3sc8mq3dawf4vm8kxvc-python3.14-plover-5.4.2 \
  /nix/store/fymyjyzlqhgq5scnhjvp0dkf4jqp6ak6-python3.13-plover-modal-dictionary-0.0.3-dist \
  /nix/store/y8836cbxaabk0vswfjy3a52xzzlsyrbc-python3.14-plover-5.4.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/772fvibji823l9nhzk4w1nl8cy7csw35-python3.14-plover-last-translation-0.0.2-dist \
  /nix/store/ssplgigwq2d0fygqk7ra14qcbca7w3q7-python3.13-plover-5.4.2 \
  /nix/store/qdvzw5x9yf38dlvmygw17ff9yny9dk73-python3.14-plover-stitching-0.1.0-dist \
  /nix/store/qn1z6vrlihkz6sdb8k024ckfykwxq3lw-python3.13-plover-last-translation-0.0.2-dist \
  /nix/store/zi5i8hj47mv0lwyvvbilb91b0fjk92dh-python3.14-plover-lapwing-aio-1.5.0-dist \
  /nix/store/zy3wk1i34gpgicfza4kpk02m5zzjd1dh-python3.13-plover-dict-commands-0.2.5-dist \
  /nix/store/6jv31hm0ja8flyhp12l4cbl6p5np9blz-python3.14-plover-5.4.2 \
  /nix/store/4ncrp63l0blj1g86i7cm8milqwhgpr30-python3.14-plover-python-dictionary-1.2.1 \
  /nix/store/jb8pfsf5pi2pi59f8kb24k88mnzx9ad1-python3.13-plover-python-dictionary-1.2.1 \
  /nix/store/cckyh9pahcs1rwj1lwga3104pkqi0avc-python3.13-plover-stitching-0.1.0-dist \
  /nix/store/yagy1zy2x3x8nkkg5npip0gjcmpg9lbx-python3.13-plover-lapwing-aio-1.5.0-dist \
  /nix/store/hzzgcbbl7mwca2wjb3ckf5w7qnjy5q0f-python3.14-plover-dict-commands-0.2.5 \
  /nix/store/dkzar5mlw4vjz3fxfbclpsmg1laln9yz-python3.14-plover-python-dictionary-1.2.1-dist \
  /nix/store/vmdzafwmrmii5h5kc05sidvkdlcf5pqm-python3.14-plover-5.4.2 \
  /nix/store/89fzpsgpkk2qqv4kqr4abl2anfr2yhkp-python3.14-plover-lapwing-aio-1.5.0 \
  /nix/store/jcarr9a20rj1r145vh6y1qwmf90nmf1z-python3.13-plover-python-dictionary-1.2.1-dist \
  /nix/store/01gl64q4028ilgybv70744m9jvh74b8y-python3.14-plover-modal-dictionary-0.0.3-dist \
  /nix/store/1baknpd3ws6n3xq7l8rkah54f4g03ppc-python3.14-plover-dict-commands-0.2.5-dist \
  /nix/store/xlxlg8w88njpf0i2csj7hrbi89xc5dzy-python3.13-plover-last-translation-0.0.2 \
  /nix/store/15v6lzgpsj7yq1r8gvn4szxgjl81g34v-python3.13-plover-modal-dictionary-0.0.3-dist \
  /nix/store/220inal0d6bj18jl1prrqgi6zzy8xbw0-python3.13-plover-dict-commands-0.2.5 \
  /nix/store/nvbgv5s8hj05r9mh3h5pd6mb14r57hp1-python3.13-plover-modal-dictionary-0.0.3 \
  /nix/store/mrmqxcp005n4gnghynl5yaarwbml5yih-python3.13-plover-lapwing-aio-1.5.0 \
  /nix/store/alhhhwcdai8qlwad1n6mnpqk3d7374rx-python3.14-plover-stitching-0.1.0 \
  /nix/store/jkgsndzywzzjzm7i3sb2lspigz27m4q9-python3.14-plover-5.4.2-dist \
  /nix/store/m20rmzi076xvpj6032mbjrcvkpbzrkni-python3.13-plover-5.4.2-dist \
  /nix/store/dwiih1dkcmg2kc0gl2dwkjfg62qw7g9w-python3.14-plover-last-translation-0.0.2 \
  /nix/store/nf417626w470yjmrix0sjrybirn6gpy9-python3.13-plover-stitching-0.1.0 \
  /nix/store/1ngkgdnlvaibvh6hrpi502akz7agrk6j-python3.14-plover-modal-dictionary-0.0.3 \
  /nix/store/xjks7sbkd27i9n0j6zvna9b8v7sg9hqs-python3.14-plover-5.4.2-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.plover-combo
- python314Packages.plover-combo

  :white_check_mark: 15 packages built:

- python313Packages.plover (python313Packages.plover_5)
- python313Packages.plover-dict-commands
- python313Packages.plover-lapwing-aio
- python313Packages.plover-last-translation
- python313Packages.plover-modal-dictionary
- python313Packages.plover-python-dictionary
- python313Packages.plover-stitching
- plover (plover_5)
- python314Packages.plover (python314Packages.plover_5)
- python314Packages.plover-last-translation
- python314Packages.plover-modal-dictionary
- python314Packages.plover-python-dictionary
- python314Packages.plover-stitching
- python314Packages.plover-dict-commands
- python314Packages.plover-lapwing-aio

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.plover-combo
- python313Packages.plover-combo

  :white_check_mark: 15 packages built:

- plover (plover_5)
- python313Packages.plover (python313Packages.plover_5)
- python313Packages.plover-lapwing-aio
- python313Packages.plover-last-translation
- python313Packages.plover-modal-dictionary
- python313Packages.plover-python-dictionary
- python313Packages.plover-stitching
- python314Packages.plover (python314Packages.plover_5)
- python314Packages.plover-dict-commands
- python314Packages.plover-lapwing-aio
- python314Packages.plover-last-translation
- python314Packages.plover-modal-dictionary
- python314Packages.plover-python-dictionary
- python314Packages.plover-stitching
- python313Packages.plover-dict-commands

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python313Packages.plover-combo
- python314Packages.plover-combo

  :white_check_mark: 15 packages built:

- plover (plover_5)
- python313Packages.plover (python313Packages.plover_5)
- python313Packages.plover-dict-commands
- python313Packages.plover-lapwing-aio
- python313Packages.plover-last-translation
- python313Packages.plover-modal-dictionary
- python313Packages.plover-python-dictionary
- python313Packages.plover-stitching
- python314Packages.plover (python314Packages.plover_5)
- python314Packages.plover-dict-commands
- python314Packages.plover-lapwing-aio
- python314Packages.plover-last-translation
- python314Packages.plover-modal-dictionary
- python314Packages.plover-python-dictionary
- python314Packages.plover-stitching
