From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] travis: split build into matrix of 3
Date: Fri, 15 Jul 2016 19:49:56 +0000
Message-ID: <16563.c233053419@nixpkgs.nixlore.dev>
In-Reply-To: <16563@nixpkgs.nixlore.dev>
References: <16563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16563#issuecomment-233053419
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay here's another one:

```
these derivations will be built:
  /nix/store/xi2g7593l27rlqsyq6b6jzzz9gb7kxn4-fontconfig-2.11.1.drv
  /nix/store/zcgq15si83ff1wy0xqcpyg1rc2sb5w7k-libXft-2.3.2.drv
  /nix/store/r6wv03mk53wgcvg6p33bnxl086l0sfiy-tk-8.6.4.drv
  /nix/store/2gfi1mp1cirwx1l04asrlqp9bl1a4453-python3-3.5.2.drv
  /nix/store/h51sh3iic8r6vl22yk52r4zg1q318q8l-hook.drv
  /nix/store/lc1nr4s3gw5nmf516miiwyrq3790v8cf-python-3.5.2-bootstrapped-pip-8.1.2.drv
  /nix/store/rz8javidgjay6dq6qkl4kl1nvn9bhwrl-python3.5m-setuptools-19.4.drv
  /nix/store/xx8qlcbn18fa0bshl6ycd1flfx787i7a-python3.5-py-1.4.31.drv
  /nix/store/jibbfz1ibxb9fbibqmnkqan757bnzj8c-python3.5-pytest-2.9.2.drv
  /nix/store/1k8x05ff2fb8i3hizihnp6avsjqpqjrm-python3.5-requests-2.9.1.drv
  /nix/store/3vswjlsqjwjz0mm200bfhri4g7qyr4mb-python3.5-characteristic-14.1.0.drv
  /nix/store/sx476is5v3kvn22r0pvskypk4n8apkx7-python3.5-dogpile.core-0.4.1.drv
  /nix/store/6kd4f1i6wml7bjzhyl6pvxdaqc1a8sn3-python3.5-dogpile.cache-0.5.4.drv
  /nix/store/8i0m3nmyxwhjyy7q7xlayxzhj1r65far-python3.5-pbr-1.8.1.drv
  /nix/store/9585mrb9a9s2b2qh0mpdc8ps5m993qd3-python3.5-click-6.6.drv
  /nix/store/b9knv9dh1c98jiqg2l5cz1qw133a1vs0-git-2.9.1.drv
  /nix/store/k23743dvs5hmsnixksrxhp7r8z5lly04-nox-0.0.4.drv
```

I don't know how the binary stores works to really understand this properly.
