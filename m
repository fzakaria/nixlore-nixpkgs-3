From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-c: 0.15.0 -> 0.18.2
Date: Sun, 25 Oct 2026 15:59:11 +0000
Message-ID: <529757.c6399852046@nixpkgs.nixlore.dev>
In-Reply-To: <529757@nixpkgs.nixlore.dev>
References: <529757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529757#issuecomment-6399852046
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025155911.8IIh6HWV3m6GHWuQov9xgqkM8fDsnKMZSwGRL9LNwQ4@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 529757`
Commit: [`73df11eb7ab7bf700bdd82d19c1a65d1cb19af90`](https://github.com/NixOS/nixpkgs/commit/73df11eb7ab7bf700bdd82d19c1a65d1cb19af90) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/73df11eb7ab7bf700bdd82d19c1a65d1cb19af90..pull/529757/head))
Merge: [`63220740681b046f795702288ecaa1eeaaa4b539`](https://github.com/NixOS/nixpkgs/commit/63220740681b046f795702288ecaa1eeaaa4b539)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40197277060/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qwixvxsdqilrlvrv0d7h9f2bv7hd489j-syslog-ng-4.12.0-man \
  /nix/store/0y2iifscbwfq2km9kn21179hy1a9h1n4-php-amqp-2.2.0 \
  /nix/store/bjm56c60dzrryhn2s1bxnzzsycmbkhrp-rsyslog-8.2608.0 \
  /nix/store/rc8kb90y9cpdwmh301j58phg6y3xvl7x-collectd-5.12.0 \
  /nix/store/flqw2sz2mri71rvavc36k55f431w5dih-rabbitmq-c-0.18.1 \
  /nix/store/dx920my4lggmc71ac427ivl2h4x8m3a1-php-amqp-2.2.0 \
  /nix/store/a407d0brjfr41hwnxr8mdz6v4hd4qs2r-php-amqp-2.2.0 \
  /nix/store/bsrkck08nb6l0nrqr9cncdrk6m8iycb0-rabbitmq-c-0.18.1-dev \
  /nix/store/13270lar3z3nq018ga0l0gja755mhw8k-syslog-ng-4.12.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jw0nd3fdzhaprqkfr006r2w04mrpv9f6-qemu-11.1.2 \
  /nix/store/xqpm8g9m6qr9x3cifg0xzk8ri6g6fpmw-ceph-20.2.4-client \
  /nix/store/5wf7zbdj5hw32s9flfyk90j615k8jh7q-rabbitmq-c-0.18.1 \
  /nix/store/hbhc2x6qhqmxdhzfl1yxa4gr2jii86bf-ceph-20.2.4-dev \
  /nix/store/0j2rfrrjkpjwc6fzyw8ihq8zhvv87v65-ceph-20.2.4-man \
  /nix/store/kw9q3b13290sash9nzwjrgkqx54j06wn-qemu-11.1.2-ga \
  /nix/store/y3zm2x38mr1k3k8vl9p4914d2cfwzf9z-ceph-20.2.4-doc \
  /nix/store/489kmlajdiwb0swzqbnm52ppx5k6jmvq-ceph-csi-3.18.1 \
  /nix/store/8k3l80wp9asiqwlngfjfx0r12drgvxl0-rsyslog-8.2608.0 \
  /nix/store/pbf0xvhz89sh9gw19apc1j56fgkz3201-syslog-ng-4.12.0-man \
  /nix/store/f5rjvmj2gnpkrclnsf50n64inq6agyiw-collectd-5.12.0 \
  /nix/store/0n0ncvkrw7sl20fg5r1q2liwfxc2v5rk-php-amqp-2.2.0 \
  /nix/store/p6i3cgb80zn5xs99w0c1yx42gzw2l4pj-ceph-20.2.4-lib \
  /nix/store/7dpkjbppq6fkshyys76pinpw3hanjvc4-rabbitmq-c-0.18.1-dev \
  /nix/store/vfqsxj9kich346h9m86fqiwg3q5gqhqm-ceph-20.2.4 \
  /nix/store/fwdqyjbvpzj8098nlm1qd672b7zwxpkx-qemu-11.1.2-doc \
  /nix/store/f2028d9pss2yrclga7j61981ylbrk10j-qemu-11.1.2-debug \
  /nix/store/sva77bv3hmnykdkmjy8g5j412l0cb262-syslog-ng-4.12.0 \
  /nix/store/l36xr00rbnzyj6n774fqfwqmdvfgzvmh-php-amqp-2.2.0 \
  /nix/store/3mjmv9f3zr40sn3vn86rgf63q7cki84q-php-amqp-2.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w7gqsw51kx6pn7m5hq06dx2zgc8rf0zw-php-amqp-2.2.0 \
  /nix/store/6xg69czy129s26jzghskqvfnb2yaq47v-php-amqp-2.2.0 \
  /nix/store/0yqjnzjbq4hkkczmdmq3xbiyfwrnc5gq-rabbitmq-c-0.18.1 \
  /nix/store/2yn4fwxw4rp4z1k8wh908w1yflz3wbgs-php-amqp-2.2.0 \
  /nix/store/4hvzspdjq1k9yrwxycazanbm560cxc94-rabbitmq-c-0.18.1-dev
```
---
### `x86_64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- php82Extensions.amqp

  :x: 4 packages failed to build:

- ceph (ceph-client, ceph-dev, libceph)
- ceph-csi
- sambaFull (samba4Full)
- qemu_full

  :white_check_mark: 7 packages built:

- php83Extensions.amqp
- php84Extensions.amqp
- phpExtensions.amqp (php85Extensions.amqp)
- rabbitmq-c
- rsyslog
- syslogng
- collectd

---
### `aarch64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- php82Extensions.amqp

  :white_check_mark: 10 packages built:

- ceph (ceph-dev, libceph)
- ceph-csi
- php84Extensions.amqp
- phpExtensions.amqp (php85Extensions.amqp)
- php83Extensions.amqp
- rabbitmq-c
- rsyslog
- syslogng
- collectd
- qemu_full

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- php82Extensions.amqp

  :white_check_mark: 4 packages built:

- php83Extensions.amqp
- php84Extensions.amqp
- phpExtensions.amqp (php85Extensions.amqp)
- rabbitmq-c
