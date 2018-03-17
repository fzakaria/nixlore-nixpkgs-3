From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pyspark
Date: Sat, 17 Mar 2018 17:20:03 +0000
Message-ID: <36529.c373937216@nixpkgs.nixlore.dev>
In-Reply-To: <36529@nixpkgs.nixlore.dev>
References: <36529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36529#issuecomment-373937216
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36529&attempt_id=27a8115a-a650-4108-acdc-777471c8e170)

Attempted: pythonPackages.pyspark

Partial log (click to expand)
```
/nix/store/55j9ry57v71qjhv99bcrx61x4gf455ng-python2.7-pyspark-2.3.0/lib/python2.7/site-packages/pyspark/bin/beeline: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/55j9ry57v71qjhv99bcrx61x4gf455ng-python2.7-pyspark-2.3.0/lib/python2.7/site-packages/pyspark/bin/spark-sql: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/55j9ry57v71qjhv99bcrx61x4gf455ng-python2.7-pyspark-2.3.0/lib/python2.7/site-packages/pyspark/bin/find-spark-home: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/55j9ry57v71qjhv99bcrx61x4gf455ng-python2.7-pyspark-2.3.0/lib/python2.7/site-packages/pyspark/bin/spark-shell: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/55j9ry57v71qjhv99bcrx61x4gf455ng-python2.7-pyspark-2.3.0/lib/python2.7/site-packages/pyspark/bin/spark-submit: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/55j9ry57v71qjhv99bcrx61x4gf455ng-python2.7-pyspark-2.3.0/lib/python2.7/site-packages/pyspark/bin/sparkR: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/55j9ry57v71qjhv99bcrx61x4gf455ng-python2.7-pyspark-2.3.0/lib/python2.7/site-packages/pyspark/bin/run-example: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/55j9ry57v71qjhv99bcrx61x4gf455ng-python2.7-pyspark-2.3.0...
wrapping `/nix/store/55j9ry57v71qjhv99bcrx61x4gf455ng-python2.7-pyspark-2.3.0/bin/find_spark_home.py'...
/nix/store/55j9ry57v71qjhv99bcrx61x4gf455ng-python2.7-pyspark-2.3.0
```
