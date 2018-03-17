From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pyspark
Date: Sat, 17 Mar 2018 13:58:41 +0000
Message-ID: <36529.c373922122@nixpkgs.nixlore.dev>
In-Reply-To: <36529@nixpkgs.nixlore.dev>
References: <36529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36529#issuecomment-373922122
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36529&attempt_id=1f9d360e-9c2a-419d-938e-f75943f61ebf)

Attempted: pythonPackages.pyspark

Partial log (click to expand)
```
/nix/store/slpqdah8k1sp06gnydymgknqn7i0pbm0-python2.7-pyspark-2.3.0/lib/python2.7/site-packages/pyspark/bin/pyspark: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/slpqdah8k1sp06gnydymgknqn7i0pbm0-python2.7-pyspark-2.3.0/lib/python2.7/site-packages/pyspark/bin/run-example: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/slpqdah8k1sp06gnydymgknqn7i0pbm0-python2.7-pyspark-2.3.0/lib/python2.7/site-packages/pyspark/bin/spark-class: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/slpqdah8k1sp06gnydymgknqn7i0pbm0-python2.7-pyspark-2.3.0/lib/python2.7/site-packages/pyspark/bin/spark-shell: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/slpqdah8k1sp06gnydymgknqn7i0pbm0-python2.7-pyspark-2.3.0/lib/python2.7/site-packages/pyspark/bin/spark-sql: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/slpqdah8k1sp06gnydymgknqn7i0pbm0-python2.7-pyspark-2.3.0/lib/python2.7/site-packages/pyspark/bin/spark-submit: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/slpqdah8k1sp06gnydymgknqn7i0pbm0-python2.7-pyspark-2.3.0/lib/python2.7/site-packages/pyspark/bin/sparkR: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/slpqdah8k1sp06gnydymgknqn7i0pbm0-python2.7-pyspark-2.3.0...
wrapping `/nix/store/slpqdah8k1sp06gnydymgknqn7i0pbm0-python2.7-pyspark-2.3.0/bin/find_spark_home.py'...
/nix/store/slpqdah8k1sp06gnydymgknqn7i0pbm0-python2.7-pyspark-2.3.0
```
