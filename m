From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recoll: Add support to build without QT
Date: Thu, 05 Jul 2018 15:21:53 +0000
Message-ID: <42876.c402759139@nixpkgs.nixlore.dev>
In-Reply-To: <42876@nixpkgs.nixlore.dev>
References: <42876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42876#issuecomment-402759139
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42876&attempt_id=55e931d1-69cb-4b27-b285-f252df1c0177)

Attempted: recoll

Partial log (click to expand)
```
/nix/store/clz2gmmz5q1pnysbxdbyc8452hhi0ija-recoll-1.23.7/share/recoll/filters/rcldia: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/fh8z4sniyv18b4jf32f3gnn862bvwc3f-python-2.7.15/bin/python2"
/nix/store/clz2gmmz5q1pnysbxdbyc8452hhi0ija-recoll-1.23.7/share/recoll/filters/rclchm: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/fh8z4sniyv18b4jf32f3gnn862bvwc3f-python-2.7.15/bin/python2"
/nix/store/clz2gmmz5q1pnysbxdbyc8452hhi0ija-recoll-1.23.7/share/recoll/filters/rclcheckneedretry.sh: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/clz2gmmz5q1pnysbxdbyc8452hhi0ija-recoll-1.23.7/share/recoll/filters/rclaudio: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/fh8z4sniyv18b4jf32f3gnn862bvwc3f-python-2.7.15/bin/python2"
/nix/store/clz2gmmz5q1pnysbxdbyc8452hhi0ija-recoll-1.23.7/share/recoll/filters/rclaptosidman: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/clz2gmmz5q1pnysbxdbyc8452hhi0ija-recoll-1.23.7/share/recoll/filters/rclabw: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/clz2gmmz5q1pnysbxdbyc8452hhi0ija-recoll-1.23.7/share/recoll/filters/rcl7z: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/fh8z4sniyv18b4jf32f3gnn862bvwc3f-python-2.7.15/bin/python2"
/nix/store/clz2gmmz5q1pnysbxdbyc8452hhi0ija-recoll-1.23.7/share/recoll/filters/hotrecoll.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/fh8z4sniyv18b4jf32f3gnn862bvwc3f-python-2.7.15/bin/python"
checking for references to /build in /nix/store/clz2gmmz5q1pnysbxdbyc8452hhi0ija-recoll-1.23.7...
/nix/store/clz2gmmz5q1pnysbxdbyc8452hhi0ija-recoll-1.23.7
```
