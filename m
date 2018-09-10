From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sickrage: init at v2018.07.21-1
Date: Mon, 10 Sep 2018 19:57:57 +0000
Message-ID: <46214.c420040164@nixpkgs.nixlore.dev>
In-Reply-To: <46214@nixpkgs.nixlore.dev>
References: <46214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46214#issuecomment-420040164
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46214&attempt_id=a0c8ca07-30b2-460c-bca2-41113b1534fa)

Attempted: sickrage

Partial log (click to expand)
```
/nix/store/gxkrwibjcs1www5xm9f8nhlyj69z8dga-sickrage-v2018.07.21-1/SickBeard.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/s9mj8zzg7b0zj7s0k4rx3hdsiayr3ckn-python-2.7.15/bin/python2.7"
/nix/store/gxkrwibjcs1www5xm9f8nhlyj69z8dga-sickrage-v2018.07.21-1/lib/rarfile/dumprar.py: interpreter directive changed from " /usr/bin/env python" to "/nix/store/s9mj8zzg7b0zj7s0k4rx3hdsiayr3ckn-python-2.7.15/bin/python"
/nix/store/gxkrwibjcs1www5xm9f8nhlyj69z8dga-sickrage-v2018.07.21-1/lib/imdb/locale/rebuildmo.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/s9mj8zzg7b0zj7s0k4rx3hdsiayr3ckn-python-2.7.15/bin/python"
/nix/store/gxkrwibjcs1www5xm9f8nhlyj69z8dga-sickrage-v2018.07.21-1/lib/imdb/locale/generatepot.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/s9mj8zzg7b0zj7s0k4rx3hdsiayr3ckn-python-2.7.15/bin/python"
/nix/store/gxkrwibjcs1www5xm9f8nhlyj69z8dga-sickrage-v2018.07.21-1/lib/pbr/tests/testpackage/setup.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/s9mj8zzg7b0zj7s0k4rx3hdsiayr3ckn-python-2.7.15/bin/python"
/nix/store/gxkrwibjcs1www5xm9f8nhlyj69z8dga-sickrage-v2018.07.21-1/runscripts/init.ubuntu: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/gxkrwibjcs1www5xm9f8nhlyj69z8dga-sickrage-v2018.07.21-1/runscripts/init.freebsd: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/gxkrwibjcs1www5xm9f8nhlyj69z8dga-sickrage-v2018.07.21-1/runscripts/init.fedora: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/gxkrwibjcs1www5xm9f8nhlyj69z8dga-sickrage-v2018.07.21-1/runscripts/init.debian: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/gxkrwibjcs1www5xm9f8nhlyj69z8dga-sickrage-v2018.07.21-1
```
