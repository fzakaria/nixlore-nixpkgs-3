From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa: 2.2.4 -> 2.2.5
Date: Thu, 19 Apr 2018 13:52:29 +0000
Message-ID: <39119.c382743884@nixpkgs.nixlore.dev>
In-Reply-To: <39119@nixpkgs.nixlore.dev>
References: <39119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39119#issuecomment-382743884
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39119&attempt_id=fbebf82f-08a3-4bd6-887b-ea58d9fe379b)

Attempted: sherpa

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/ycbj2qimym0489w0bqyaw0rzlqz9a4zj-sherpa-2.2.5
/nix/store/ycbj2qimym0489w0bqyaw0rzlqz9a4zj-sherpa-2.2.5/share/SHERPA-MC/makelibs: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/ycbj2qimym0489w0bqyaw0rzlqz9a4zj-sherpa-2.2.5/bin/plot_stats.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/ycbj2qimym0489w0bqyaw0rzlqz9a4zj-sherpa-2.2.5/bin/make2scons: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/ycbj2qimym0489w0bqyaw0rzlqz9a4zj-sherpa-2.2.5/bin/init_nlo.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/ycbj2qimym0489w0bqyaw0rzlqz9a4zj-sherpa-2.2.5/bin/plot_graphs.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/ycbj2qimym0489w0bqyaw0rzlqz9a4zj-sherpa-2.2.5/bin/Sherpa-config: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/ycbj2qimym0489w0bqyaw0rzlqz9a4zj-sherpa-2.2.5/bin/get_bibtex: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/ycbj2qimym0489w0bqyaw0rzlqz9a4zj-sherpa-2.2.5...
warning: SQLite database '/nix/var/nix/db/db.sqlite' is busy
```
