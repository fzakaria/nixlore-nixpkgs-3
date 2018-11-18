From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flink: 1.6.1 -> 1.6.2
Date: Sun, 18 Nov 2018 19:07:34 +0000
Message-ID: <50592.c439717134@nixpkgs.nixlore.dev>
In-Reply-To: <50592@nixpkgs.nixlore.dev>
References: <50592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50592#issuecomment-439717134
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50592&attempt_id=c4a6788e-2c8a-4014-bc5f-b2e7b45ebb90)

Attempted: flink, flink_1_5

Partial log (click to expand)
```
/nix/store/y2zqgclp8p5rxp1jy91az5mwzq6vld3m-flink-1.6.2/opt/flink/bin/taskmanager.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/y2zqgclp8p5rxp1jy91az5mwzq6vld3m-flink-1.6.2/opt/flink/bin/flink: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/y2zqgclp8p5rxp1jy91az5mwzq6vld3m-flink-1.6.2/opt/flink/bin/jobmanager.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/y2zqgclp8p5rxp1jy91az5mwzq6vld3m-flink-1.6.2/opt/flink/bin/start-zookeeper-quorum.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/y2zqgclp8p5rxp1jy91az5mwzq6vld3m-flink-1.6.2/opt/flink/bin/yarn-session.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/y2zqgclp8p5rxp1jy91az5mwzq6vld3m-flink-1.6.2/opt/flink/bin/standalone-job.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/y2zqgclp8p5rxp1jy91az5mwzq6vld3m-flink-1.6.2/opt/flink/bin/flink-console.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/y2zqgclp8p5rxp1jy91az5mwzq6vld3m-flink-1.6.2...
/nix/store/y2zqgclp8p5rxp1jy91az5mwzq6vld3m-flink-1.6.2
/nix/store/s2mnx9gjh1d5xhf0lvjz3pfbfn9c3b8m-flink-1.5.5
```
