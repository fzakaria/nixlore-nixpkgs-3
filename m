From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Apache Spark address CVE-2017-12612
Date: Thu, 11 Jan 2018 13:04:18 +0000
Message-ID: <33739.r88158990@nixpkgs.nixlore.dev>
In-Reply-To: <33739@nixpkgs.nixlore.dev>
References: <33739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33739#pullrequestreview-88158990
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-linux

```
/nix/store/cx2b3f2g3kk98558q5bmjaqm97qi60qh-spark-2.2.1/lib/spark-2.2.1-bin-hadoop2.7/sbin/stop-mesos-dispatcher.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/nkq0n2m4shlbdvdq0qijib5zyzgmn0vq-bash-4.4-p12/bin/bash"
/nix/store/cx2b3f2g3kk98558q5bmjaqm97qi60qh-spark-2.2.1/lib/spark-2.2.1-bin-hadoop2.7/sbin/stop-mesos-shuffle-service.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/nkq0n2m4shlbdvdq0qijib5zyzgmn0vq-bash-4.4-p12/bin/bash"
/nix/store/cx2b3f2g3kk98558q5bmjaqm97qi60qh-spark-2.2.1/lib/spark-2.2.1-bin-hadoop2.7/sbin/start-history-server.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/nkq0n2m4shlbdvdq0qijib5zyzgmn0vq-bash-4.4-p12/bin/bash"
/nix/store/cx2b3f2g3kk98558q5bmjaqm97qi60qh-spark-2.2.1/lib/spark-2.2.1-bin-hadoop2.7/sbin/stop-all.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/nkq0n2m4shlbdvdq0qijib5zyzgmn0vq-bash-4.4-p12/bin/bash"
/nix/store/cx2b3f2g3kk98558q5bmjaqm97qi60qh-spark-2.2.1/lib/spark-2.2.1-bin-hadoop2.7/sbin/stop-shuffle-service.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/nkq0n2m4shlbdvdq0qijib5zyzgmn0vq-bash-4.4-p12/bin/bash"
/nix/store/cx2b3f2g3kk98558q5bmjaqm97qi60qh-spark-2.2.1/lib/spark-2.2.1-bin-hadoop2.7/python/run-tests.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/6yb5rvr6rvgvx8ylpchwz808djfw07rb-python-2.7.14/bin/python"
/nix/store/cx2b3f2g3kk98558q5bmjaqm97qi60qh-spark-2.2.1/lib/spark-2.2.1-bin-hadoop2.7/python/run-tests: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/nkq0n2m4shlbdvdq0qijib5zyzgmn0vq-bash-4.4-p12/bin/bash"
/nix/store/cx2b3f2g3kk98558q5bmjaqm97qi60qh-spark-2.2.1/lib/spark-2.2.1-bin-hadoop2.7/python/pyspark/find_spark_home.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/6yb5rvr6rvgvx8ylpchwz808djfw07rb-python-2.7.14/bin/python"
checking for references to /tmp/nix-build-spark-2.2.1.drv-0 in /nix/store/cx2b3f2g3kk98558q5bmjaqm97qi60qh-spark-2.2.1...
/nix/store/cx2b3f2g3kk98558q5bmjaqm97qi60qh-spark-2.2.1
```
