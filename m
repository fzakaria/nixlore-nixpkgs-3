From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.types-psycopg2: 2.9.21.20260724 -> 2.9.21.20261206
Date: Tue, 03 Nov 2026 17:39:13 +0000
Message-ID: <494317.c6611144163@nixpkgs.nixlore.dev>
In-Reply-To: <494317@nixpkgs.nixlore.dev>
References: <494317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494317#issuecomment-6611144163
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261103173913.mC4KdaMppLfC8aszWGxsF3yQTZWcBqRYaL-_JoPMxfw@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 494317`
Commit: [`48894057fad4c1f1fdd86462120931ce7e5278e2`](https://github.com/NixOS/nixpkgs/commit/48894057fad4c1f1fdd86462120931ce7e5278e2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/48894057fad4c1f1fdd86462120931ce7e5278e2..pull/494317/head))
Merge: [`447b3e12cad0ead9c9ab8d5e7c0ab6a4771dc6a3`](https://github.com/NixOS/nixpkgs/commit/447b3e12cad0ead9c9ab8d5e7c0ab6a4771dc6a3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41664962521/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n8kdnz362fzd0lzkg9c97x34sf03mkz6-python3.13-swh-auth-0.10.2 \
  /nix/store/qvha2j5q53lcpbxinc7f2xxz2msmi2hq-python3.14-swh-auth-0.10.2 \
  /nix/store/a0dal5jbf6cby6jfrdp9wzbg2f4fc25j-python3.14-swh-storage-4.2.0 \
  /nix/store/0rjnih735yzgbl2hdgv85v3ljmjdwjrm-python3.13-types-psycopg2-2.9.21.20261030-dist \
  /nix/store/7ska1rhsw6fkyvvp2n5m20wnwx70cp13-python3.14-swh-storage-4.2.0-dist \
  /nix/store/qhp32mp5f4622mdqwxrnd6xin9mmp8n2-python3.13-swh-journal-2.0.0 \
  /nix/store/83l34k3cyjmlzp06x002p94hjpxwwy89-python3.13-swh-scanner-0.8.3 \
  /nix/store/21kgsjavpyzyhs04r6s72d48fwgqn7m4-python3.13-swh-scanner-0.8.3-dist \
  /nix/store/0znrlqxy5k3lmd25s876lmfff6859nzy-python3.14-swh-scheduler-3.3.2 \
  /nix/store/q2wk7scn84v5wgpcl3mbg0b95aip0gjq-python3.13-swh-journal-2.0.0-dist \
  /nix/store/cnxp9pjapdh4snvfwdgxdbqgwwbckvfd-python3.13-swh-core-4.6.2-dist \
  /nix/store/iph4fa3vw3ad55qmxrlby5i92kqkpksa-python3.13-swh-core-4.6.2 \
  /nix/store/kfrsaik5cd0aqrq5n97jsk7812x50wln-python3.14-types-psycopg2-2.9.21.20261030-dist \
  /nix/store/jdf29hic8fpw06xwgh1mc2mg439fhzma-python3.14-swh-web-client-0.9.2 \
  /nix/store/99dp63n9syc72vinc2vp9yzdsr8i62fh-python3.13-swh-objstorage-5.1.0 \
  /nix/store/0b2s5rp71yrn6qzr8bap05gfwhb7har5-python3.14-swh-objstorage-5.1.0-dist \
  /nix/store/2lg7p8pxn702bpqks93qp3bnkqwvpn7v-python3.14-swh-auth-0.10.2-dist \
  /nix/store/ag3aq70zlsxlj445sirhdajf5haci05v-python3.13-swh-auth-0.10.2-dist \
  /nix/store/0xf63k37k1ma9qfrdvsvs5vnhas1v0j7-python3.13-django-types-0.24.0-dist \
  /nix/store/s309c4pk8v6bz24fcrjwqbc1p5a0gpif-python3.14-swh-objstorage-5.1.0 \
  /nix/store/im8pb7j9p2zamvlfnfp9vf3sscqy8vbs-python3.14-swh-scheduler-3.3.2-dist \
  /nix/store/vk50w2ksv01iii755hs8iway9iyqxi4a-python3.13-types-psycopg2-2.9.21.20261030 \
  /nix/store/lx7pc6h9kkmqwijxbcrmavzc5b1rnqda-python3.13-swh-web-client-0.9.2-dist \
  /nix/store/gfi5gh30q2kfckf72f8rzpjj77i8zk3w-python3.14-swh-export-1.11.8 \
  /nix/store/vfjzf3xn3dn6ay8rqjgspw3377jbigcb-python3.14-swh-web-client-0.9.2-dist \
  /nix/store/gm3znskf5p5cv5pi5b1dxfpngqbs7v06-python3.14-django-types-0.24.0 \
  /nix/store/h7n8cqc4brkbv4zkfjv8xn88s9xq3f0d-swh \
  /nix/store/4ikql8q7dbz2gx0p1q6j8r6h5m7n6nhi-python3.14-swh-journal-2.0.0 \
  /nix/store/8ln1glc1y2829qyfid6b96vk9d3mkpyf-python3.13-swh-web-client-0.9.2 \
  /nix/store/7m3kwqifac0v8dhnha675dh34zz23s03-python3.13-swh-objstorage-5.1.0-dist \
  /nix/store/lqvd5hxdaqf9yn7c4csvc284fxqjamb4-python3.14-swh-core-4.6.2 \
  /nix/store/27hhrgrqmyj02zy5dpx6j3bxlvj8r0g1-python3.14-types-psycopg2-2.9.21.20261030 \
  /nix/store/f3yzlc0fyi98kkxnrg9dkwiwn0v654lr-python3.14-swh-export-1.11.8-dist \
  /nix/store/by815x39h3sj0y3bh6s1ldjqa09iz6va-python3.14-django-types-0.24.0-dist \
  /nix/store/107jn2j382hwgxgb2191j9zp164g8xyy-python3.14-swh-core-4.6.2-dist \
  /nix/store/pwb081xz8jhgv721iw7ykxiwd82kj7w1-python3.14-swh-scanner-0.8.3 \
  /nix/store/190pd1yapknv01k8zcxx9xxav3hzz4wa-python3.13-django-types-0.24.0 \
  /nix/store/ksgklkqx8js6g7sjag0r97kd64m2dxcr-python3.14-swh-scanner-0.8.3-dist \
  /nix/store/6ysczbrrxng9bhdq8cd5n01hnrzhgjpi-python3.14-swh-journal-2.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i8zk5hiq37n99kni6jg4caz4va68qar2-python3.14-swh-web-client-0.9.2-dist \
  /nix/store/hgzqvzj9kqn0w6p2rjcxfaxxm8qyqkaj-python3.13-types-psycopg2-2.9.21.20261030 \
  /nix/store/fs8hwb0bhas7x3sg6g1siic8lshl51kq-python3.14-swh-scanner-0.8.3-dist \
  /nix/store/g80xmn6bka6yhdlh0ym5dc9rlfiaznz2-python3.13-swh-auth-0.10.2 \
  /nix/store/cmaf44kn6n179ak21ag8ihvqw1bbbm17-python3.14-swh-auth-0.10.2-dist \
  /nix/store/94qcnhs059l30m6672qqd5g6vsn4hk7c-python3.14-types-psycopg2-2.9.21.20261030-dist \
  /nix/store/jxx72mlz3y3w073dy78zf9g8wr0ky7wj-python3.13-django-types-0.24.0 \
  /nix/store/k2xvhwfca3r6vi6wkzz1m4kciwckqrq5-python3.13-swh-export-1.11.8-dist \
  /nix/store/56irllapvs0nkw37yawylp87fzsyvf4m-python3.14-django-types-0.24.0 \
  /nix/store/i397l4g4gaxbq7gxksrl0xphdnda0yzg-python3.14-swh-web-client-0.9.2 \
  /nix/store/s3bldvwj8rgcigcf2w3awppssl8vq7z7-python3.14-django-types-0.24.0-dist \
  /nix/store/97ix9l3byqxgbly9pcdkhkgm7h91d0zn-python3.13-swh-scheduler-3.3.2 \
  /nix/store/l36mnj0b42wd81h1pqf7ma8asr9w9gj7-python3.13-types-psycopg2-2.9.21.20261030-dist \
  /nix/store/6czih6lxplvnd007ghm64jfd4lphf90q-python3.14-types-psycopg2-2.9.21.20261030 \
  /nix/store/1mlq2xgmz8pp9kfy7p3nc5js40l3a5ir-python3.14-swh-export-1.11.8-dist \
  /nix/store/zvyy17lxwa5ygwivabc3ij75q719yl5a-python3.13-swh-core-4.6.2-dist \
  /nix/store/ykbbn18dwy7v8wzc1x5is4h7hb46mfns-python3.13-swh-web-client-0.9.2-dist \
  /nix/store/fq0fyk9qhpkbr4njz8xw1rn2ax2fs1jq-swh \
  /nix/store/4k5vmz5s1b8q98lfj8k1w0ld7nhsaww5-python3.14-swh-journal-2.0.0 \
  /nix/store/qf3mkfqcd9dvrw5inw3ky1n6hg1mny42-python3.13-swh-scheduler-3.3.2-dist \
  /nix/store/s6mwwa1qbap214ycxsfsra1zv9hdn51j-python3.13-swh-core-4.6.2 \
  /nix/store/z03kqhpabqqf72ymnr98lshm43v4ycpq-python3.13-swh-scanner-0.8.3 \
  /nix/store/d4fxaps5zxy4f2j56g3fx1r1bpw1y7y7-python3.14-swh-storage-4.2.0 \
  /nix/store/f2jqpm1nw3pygskfj5h9cg60iqm9zx7h-python3.13-swh-web-client-0.9.2 \
  /nix/store/l8wpwqhkhyxy4a393jvv6k07ilcksffs-python3.14-swh-export-1.11.8 \
  /nix/store/syjpahgvcs36jwqkz1in6w0zm66wg1yq-python3.13-swh-storage-4.2.0-dist \
  /nix/store/gmpjcmyq4vjji1s79zmf1ssxifb8p8fj-python3.13-swh-journal-2.0.0 \
  /nix/store/vm6jggnzpsg5394p978bh99rc3ddb6mw-python3.13-swh-auth-0.10.2-dist \
  /nix/store/vfx04gg67qgynk4b72b9qa2scks9p2xn-python3.13-django-types-0.24.0-dist \
  /nix/store/hxrj56xbm8cdnnrimzjhjfj832dwj3pk-python3.13-swh-objstorage-5.1.0-dist \
  /nix/store/knyklxjxbb3pl7wkbnczccakix64sfpy-python3.13-swh-journal-2.0.0-dist \
  /nix/store/d8l28mmgkbx6vxk5v7pr1mp3q0p0r90g-python3.14-swh-storage-4.2.0-dist \
  /nix/store/blcqfkzc8dj7q3s77rgp6n668mqlvdy7-python3.13-swh-export-1.11.8 \
  /nix/store/qx98rpjxskiiv9sb2n8d9kz1d7mgj8i0-python3.14-swh-scheduler-3.3.2 \
  /nix/store/6l3l9lr2jnm3jk1lydjqy4ks0hxnfm7j-python3.13-swh-scanner-0.8.3-dist \
  /nix/store/k6adki66wmrb0br15r36736c5z2la4nj-python3.13-swh-storage-4.2.0 \
  /nix/store/gmvm8l3yzk72549x1i06y3kh3md6k2hq-python3.14-swh-scanner-0.8.3 \
  /nix/store/zwqd1qnzjxj98318zabc74z5j6bnh4nl-python3.14-swh-journal-2.0.0-dist \
  /nix/store/nxjf1jyyw7mh3szil048zyvv1gxamq04-python3.14-swh-scheduler-3.3.2-dist \
  /nix/store/7hx11mi8rv79sv1lal2ywaw5g3daakma-python3.14-swh-objstorage-5.1.0-dist \
  /nix/store/387prx574qajc9x77qhjy9s8hhhn18c6-python3.14-swh-core-4.6.2-dist \
  /nix/store/jfjsgfrim1g4nqncw2y1wkq21n605p2n-python3.13-swh-objstorage-5.1.0 \
  /nix/store/9m66qgx24rq49z1jagr1radfbfbnvgl6-python3.14-swh-auth-0.10.2 \
  /nix/store/avblavl5mmxajlnhw71q2vki5qhb3bh9-python3.14-swh-objstorage-5.1.0 \
  /nix/store/937936y8rfr07jgl189hnmkcmzb74r3a-python3.14-swh-core-4.6.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ki43a36mhr5v6k374mvz0qbj0cl1ygb7-python3.13-django-types-0.24.0 \
  /nix/store/lswdfllynzqqpwig2f7995icasvfrxry-python3.14-types-psycopg2-2.9.21.20261030-dist \
  /nix/store/4s5ww1gbd1pvv2n00cw6ck6lazr0mqrg-python3.13-types-psycopg2-2.9.21.20261030-dist \
  /nix/store/8cdw1mqxsd2ai1xn5lvfwfpik227bqcn-python3.14-django-types-0.24.0-dist \
  /nix/store/2cv4iikzm491dj977n1khrj5aididwff-python3.14-django-types-0.24.0 \
  /nix/store/7a2f0fffzji2z7l751acv5w1ifc3k0nc-python3.13-django-types-0.24.0-dist \
  /nix/store/x1zy83yq29vpm2jwr97pk4q326abanw0-python3.14-types-psycopg2-2.9.21.20261030 \
  /nix/store/9scigivqinn6zp8hzpk9q0qgrm6iv9jd-python3.13-types-psycopg2-2.9.21.20261030
```
---
### `x86_64-linux`

  :x: 3 packages failed to build:

- python313Packages.swh-storage
- python313Packages.swh-export
- python313Packages.swh-scheduler

  :white_check_mark: 20 packages built:

- python313Packages.django-types
- python313Packages.swh-core
- python313Packages.swh-auth
- python313Packages.swh-objstorage
- python313Packages.swh-journal
- python313Packages.swh-scanner
- python313Packages.swh-web-client
- python313Packages.types-psycopg2
- python314Packages.django-types
- python314Packages.swh-core
- python314Packages.swh-auth
- python314Packages.swh-objstorage
- python314Packages.swh-journal
- python314Packages.swh-export
- python314Packages.swh-storage
- python314Packages.swh-scheduler
- python314Packages.types-psycopg2
- python314Packages.swh-web-client
- python314Packages.swh-scanner
- swh

---
### `aarch64-linux`

  :white_check_mark: 23 packages built:

- python313Packages.django-types
- python313Packages.swh-core
- python313Packages.swh-auth
- python313Packages.swh-objstorage
- python313Packages.swh-scanner
- python313Packages.swh-journal
- python313Packages.swh-scheduler
- python313Packages.swh-web-client
- python313Packages.types-psycopg2
- python313Packages.swh-storage
- python313Packages.swh-export
- python314Packages.django-types
- python314Packages.swh-core
- python314Packages.swh-auth
- python314Packages.swh-journal
- python314Packages.swh-scanner
- python314Packages.swh-objstorage
- python314Packages.swh-export
- python314Packages.swh-web-client
- python314Packages.types-psycopg2
- python314Packages.swh-storage
- python314Packages.swh-scheduler
- swh

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.django-types
- python313Packages.types-psycopg2
- python314Packages.django-types
- python314Packages.types-psycopg2
