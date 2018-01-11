From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [17.09] Apache Spark address CVE-2017-12612
Date: Thu, 11 Jan 2018 13:05:32 +0000
Message-ID: <33740.r88159280@nixpkgs.nixlore.dev>
In-Reply-To: <33740@nixpkgs.nixlore.dev>
References: <33740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33740#pullrequestreview-88159280
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-linux

```
/nix/store/9ly43hjnwxqiwk0ygmwijxdshan1pfrk-spark-2.1.2/lib/spark-2.1.2-bin-hadoop2.4/bin/run-example: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/hqi64wjn83nw4mnf9a5z9r4vmpl72j3r-bash-4.4-p12/bin/bash"
/nix/store/9ly43hjnwxqiwk0ygmwijxdshan1pfrk-spark-2.1.2/lib/spark-2.1.2-bin-hadoop2.4/bin/spark-shell: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/hqi64wjn83nw4mnf9a5z9r4vmpl72j3r-bash-4.4-p12/bin/bash"
/nix/store/9ly43hjnwxqiwk0ygmwijxdshan1pfrk-spark-2.1.2/lib/spark-2.1.2-bin-hadoop2.4/bin/find-spark-home: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/hqi64wjn83nw4mnf9a5z9r4vmpl72j3r-bash-4.4-p12/bin/bash"
/nix/store/9ly43hjnwxqiwk0ygmwijxdshan1pfrk-spark-2.1.2/lib/spark-2.1.2-bin-hadoop2.4/bin/pyspark: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/hqi64wjn83nw4mnf9a5z9r4vmpl72j3r-bash-4.4-p12/bin/bash"
/nix/store/9ly43hjnwxqiwk0ygmwijxdshan1pfrk-spark-2.1.2/lib/spark-2.1.2-bin-hadoop2.4/bin/spark-sql: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/hqi64wjn83nw4mnf9a5z9r4vmpl72j3r-bash-4.4-p12/bin/bash"
/nix/store/9ly43hjnwxqiwk0ygmwijxdshan1pfrk-spark-2.1.2/lib/spark-2.1.2-bin-hadoop2.4/bin/spark-submit: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/hqi64wjn83nw4mnf9a5z9r4vmpl72j3r-bash-4.4-p12/bin/bash"
/nix/store/9ly43hjnwxqiwk0ygmwijxdshan1pfrk-spark-2.1.2/lib/spark-2.1.2-bin-hadoop2.4/bin/beeline: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/hqi64wjn83nw4mnf9a5z9r4vmpl72j3r-bash-4.4-p12/bin/bash"
/nix/store/9ly43hjnwxqiwk0ygmwijxdshan1pfrk-spark-2.1.2/lib/spark-2.1.2-bin-hadoop2.4/bin/spark-class: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/hqi64wjn83nw4mnf9a5z9r4vmpl72j3r-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-spark-2.1.2.drv-0 in /nix/store/9ly43hjnwxqiwk0ygmwijxdshan1pfrk-spark-2.1.2...
/nix/store/9ly43hjnwxqiwk0ygmwijxdshan1pfrk-spark-2.1.2
```
