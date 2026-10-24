From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerd: 2.4.1 -> 2.4.4
Date: Sat, 24 Oct 2026 23:43:31 +0000
Message-ID: <578064.c6391013588@nixpkgs.nixlore.dev>
In-Reply-To: <578064@nixpkgs.nixlore.dev>
References: <578064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578064#issuecomment-6391013588
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261024234331.ZI-TTA5jdFGMukEcWrP5Ybh28uNDB64fWOMLts4J3pE@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578064`
Commit: [`336f6fa9d9411a848cf3c21adab2ebeaa690d3a5`](https://github.com/NixOS/nixpkgs/commit/336f6fa9d9411a848cf3c21adab2ebeaa690d3a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/336f6fa9d9411a848cf3c21adab2ebeaa690d3a5..pull/578064/head))
Merge: [`294b9ffab0b065c7d16f75fce30aa312468146a4`](https://github.com/NixOS/nixpkgs/commit/294b9ffab0b065c7d16f75fce30aa312468146a4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40142201830/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zbzd4hkh090rmdy8bdfzpf18d8fzkjh3-nomad-driver-containerd-0.9.4 \
  /nix/store/c3b4348nd7hk71mc3fk3rw4ncmh7rab2-python3.13-jupyter-repo2docker-2025.12.0 \
  /nix/store/m6rq0sy4a3gg7h0m5dg2mcw63dikkz1r-wrkflw-0.8.0 \
  /nix/store/ncjr9lqcmlcid6riiw9bpp5n10hx12a5-containerd-2.4.2-doc \
  /nix/store/5397f34w118pyx64gv6fzv6bslwnvkxr-docker-sbom-0.7.0 \
  /nix/store/3vqdiqmr11gs90rbzldhjxj2g4cr5rbm-pipework-2017-08-22 \
  /nix/store/k8zybd2in3yc2vq4r1d9z3kxrb7251kq-docker-language-server-0.20.1 \
  /nix/store/ssifx1r9bx9lgc3d0ds99fwxw2lmkb62-devcontainer-0.89.0 \
  /nix/store/acsb4wq54rgr6bz5h57adf2pc7jw9b4c-containerd-2.4.2-man \
  /nix/store/y0c8c61r6rwsv2lsidzbs7g4zxprmdfk-copacetic-0.14.2 \
  /nix/store/cjd54zw46k5vfdgsafbnzb3mw3gr63p2-docker-25.0.16 \
  /nix/store/jiwzhi21431610dc9pjr6a563k8mf58p-airlift-0.4.0 \
  /nix/store/11max62zgkjrhch77xfy894l7b58ckg7-python3.14-jupyter-repo2docker-2025.12.0 \
  /nix/store/xab02xrc509dd55qnlzfinbnysa4k0h6-colima-0.10.3 \
  /nix/store/0hv52is049nrwmxyxa878rpzgp14dif4-docker-gc-0.1.0-unstable-2015-10-05 \
  /nix/store/dk0qj1n69w5bn2bc2l1gmjpbj15hcjn5-flintlock-0.15.2 \
  /nix/store/vq0075lhb3dxl118qw939xlsaxaqhs5s-docker-29.9.1 \
  /nix/store/sl3niyss20g5qygjx2aapyl1klf69v32-python3.14-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/qfn98j3n9gwkp09iidygbyfg2i6wm05q-fn-0.6.70 \
  /nix/store/1cnms5ia4yl5qlkcvsyv9mfh4iip09mp-clickable-8.10.0-dist \
  /nix/store/srzgw2g3cy52f5k88xlx68vkn3r4irlk-charliecloud-0.38 \
  /nix/store/7azpbd1ihrxkn4yc24iir5hiki073pkx-containerd-2.4.2 \
  /nix/store/4k44i941ag24i3bsv9ynrl0zyp48aq0q-gefyra-2.5.6 \
  /nix/store/sa1nfvkh4fnksmd8b4yd36wxxwrqjj03-docker-vackup-0-unstable-2025-12-02 \
  /nix/store/6ijrng8ji64d0gf32vq64gfphpim75yf-python3.13-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/8bany98w41hi3pmnxb69jbzyxnh1z2dg-clickable-8.10.0 \
  /nix/store/hcqiqaxd95wgw3jkflv7mjbz2s40navx-airlift-0.4.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s66w7pyvx9nvlrsxasjkg29ffkh5ailq-python3.14-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/vjyv1mjxl9dp9nxqzdnfd7fz80yhmkpw-docker-vackup-0-unstable-2025-12-02 \
  /nix/store/4vqkx0cxccdzx5s2widzj7y92hnw8ir4-docker-language-server-0.20.1 \
  /nix/store/bjljpnr4nydcrmsdvfh2jdxf282xsy3r-colima-0.10.3 \
  /nix/store/nb23s34kb6g0gzdn2gy9c2x6i69f0xa7-containerd-2.4.2-man \
  /nix/store/fwac2pwdxs4xnyhbi71kbl0kmmcqddil-copacetic-0.14.2 \
  /nix/store/b8xwbr7qabxil02afvs02a2ib835d25z-containerd-2.4.2 \
  /nix/store/wpr6k9nqkvsfb49h4bkmh3c0wv4936y7-python3.13-jupyter-repo2docker-2025.12.0 \
  /nix/store/z59ybny3ggzix77qf694xnkrsnq0f1nk-pipework-2017-08-22 \
  /nix/store/kpbhajfcln82ii0cszk4fdvnsj9fc81g-fn-0.6.70 \
  /nix/store/1lld2qsms7p8pk94626gnsq2cnycbzj9-docker-sbom-0.7.0 \
  /nix/store/5iwg0d2i1d0rwfhs7jywwakcx795jc0n-devcontainer-0.89.0 \
  /nix/store/jwc0qkqmd0sgxb3samjyw2vhvck28zxg-airlift-0.4.0 \
  /nix/store/0jfq7rw57zaml67j1iys7nsgr7zkvsc7-flintlock-0.15.2 \
  /nix/store/yy0fyk33nfaqlwsc5bn2wqdkc8lmp476-docker-25.0.16 \
  /nix/store/ilqmlk28jw0ia2j4chb8mlkycks9g5yi-clickable-8.10.0-dist \
  /nix/store/94gzhdpa0qizv9finrldfjrhy4knmiw8-python3.14-jupyter-repo2docker-2025.12.0 \
  /nix/store/00ngayzrha4siv35fd1w1cavnd2j1jcv-python3.13-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/sprib8rz8w36nfjcgf1gamj05lf9z2l6-nomad-driver-containerd-0.9.4 \
  /nix/store/c5w8cy7pxwp099v88hpkf4fqk1xkcdka-clickable-8.10.0 \
  /nix/store/qm432xfdw786yacnidg3x83y8z5f98pf-docker-29.9.1 \
  /nix/store/v2xcqygg0ba9zjl5c6997cyh00xx99hz-wrkflw-0.8.0 \
  /nix/store/f7a0zc9p8ckrj1a4g1ncmjpd19pw0sg0-docker-gc-0.1.0-unstable-2015-10-05 \
  /nix/store/mkkydcmnmh0c5pgbanvk7ianpga4hbgd-containerd-2.4.2-doc \
  /nix/store/5l43wl793x61pzlh3qk7xp5bzkanw297-charliecloud-0.38 \
  /nix/store/wry2lzq0paji0az1531r53pfvw7fwd2q-airlift-0.4.0-dist \
  /nix/store/ky0y5h81vl5k5nm89g8y11rrhwalqnd9-gefyra-2.5.6
```
---
### `x86_64-linux`

  :white_check_mark: 21 packages built:

- airlift
- charliecloud
- containerd
- copacetic
- clickable
- docker (docker_29)
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
- flintlock
- fn-cli
- devcontainer
- nomad-driver-containerd
- gefyra
- pipework
- python314Packages.jupyter-repo2docker
- wrkflw
- python313Packages.jupyter-repo2docker
- colima

---
### `aarch64-linux`

  :white_check_mark: 21 packages built:

- charliecloud
- airlift
- containerd
- copacetic
- clickable
- docker (docker_29)
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
- flintlock
- fn-cli
- gefyra
- nomad-driver-containerd
- pipework
- devcontainer
- python314Packages.jupyter-repo2docker
- wrkflw
- python313Packages.jupyter-repo2docker
- colima
