From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pyspark
Date: Sat, 17 Mar 2018 13:57:17 +0000
Message-ID: <36529.c373922033@nixpkgs.nixlore.dev>
In-Reply-To: <36529@nixpkgs.nixlore.dev>
References: <36529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36529#issuecomment-373922033
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36529&attempt_id=f4ad038a-8f82-42cd-9038-774ae3eceebc)

Attempted: pythonPackages.pyspark

Partial log (click to expand)
```
/nix/store/jhzpnwfln32x1alplnls4xx0vznpldiy-python2.7-pyspark-2.3.0/lib/python2.7/site-packages/pyspark/bin/pyspark: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/jhzpnwfln32x1alplnls4xx0vznpldiy-python2.7-pyspark-2.3.0/lib/python2.7/site-packages/pyspark/bin/sparkR: interpreter directive changed from "/bin/bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/jhzpnwfln32x1alplnls4xx0vznpldiy-python2.7-pyspark-2.3.0/lib/python2.7/site-packages/pyspark/bin/docker-image-tool.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/jhzpnwfln32x1alplnls4xx0vznpldiy-python2.7-pyspark-2.3.0/lib/python2.7/site-packages/pyspark/bin/spark-submit: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/jhzpnwfln32x1alplnls4xx0vznpldiy-python2.7-pyspark-2.3.0/lib/python2.7/site-packages/pyspark/bin/beeline: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/jhzpnwfln32x1alplnls4xx0vznpldiy-python2.7-pyspark-2.3.0/lib/python2.7/site-packages/pyspark/bin/spark-class: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/jhzpnwfln32x1alplnls4xx0vznpldiy-python2.7-pyspark-2.3.0/lib/python2.7/site-packages/pyspark/bin/run-example: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/jhzpnwfln32x1alplnls4xx0vznpldiy-python2.7-pyspark-2.3.0/lib/python2.7/site-packages/pyspark/bin/find-spark-home: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
wrapping `/nix/store/jhzpnwfln32x1alplnls4xx0vznpldiy-python2.7-pyspark-2.3.0/bin/find_spark_home.py'...
/nix/store/jhzpnwfln32x1alplnls4xx0vznpldiy-python2.7-pyspark-2.3.0
```
