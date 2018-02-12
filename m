From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildah: init at 0.11
Date: Mon, 12 Feb 2018 11:42:12 +0000
Message-ID: <34887.c364899202@nixpkgs.nixlore.dev>
In-Reply-To: <34887@nixpkgs.nixlore.dev>
References: <34887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34887#issuecomment-364899202
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34887&attempt_id=b8d43940-0c30-459d-9eec-6d77a8b31082)

Partial log (click to expand)
```
/nix/store/i23a5wmnv7vhjd8p66018li7ah44hb00-buildah-0.11/share/go/src/github.com/projectatomic/buildah/tests/test_runner.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash"
/nix/store/i23a5wmnv7vhjd8p66018li7ah44hb00-buildah-0.11/share/go/src/github.com/projectatomic/buildah/tests/test_buildah_build_rpm.sh: interpreter directive changed from "/bin/bash" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash"
/nix/store/i23a5wmnv7vhjd8p66018li7ah44hb00-buildah-0.11/share/go/src/github.com/projectatomic/buildah/examples/all-the-things.sh: interpreter directive changed from "/bin/bash -x" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash -x"
/nix/store/i23a5wmnv7vhjd8p66018li7ah44hb00-buildah-0.11/share/go/src/github.com/projectatomic/buildah/examples/copy.sh: interpreter directive changed from "/bin/bash -x" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash -x"
/nix/store/i23a5wmnv7vhjd8p66018li7ah44hb00-buildah-0.11/share/go/src/github.com/projectatomic/buildah/examples/lighttpd.sh: interpreter directive changed from "/bin/bash -x" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash -x"
/nix/store/i23a5wmnv7vhjd8p66018li7ah44hb00-buildah-0.11/share/go/src/github.com/projectatomic/buildah/libdm_tag.sh: interpreter directive changed from "/bin/bash" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash"
/nix/store/i23a5wmnv7vhjd8p66018li7ah44hb00-buildah-0.11/share/go/src/github.com/projectatomic/buildah/ostree_tag.sh: interpreter directive changed from "/bin/bash" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash"
/nix/store/i23a5wmnv7vhjd8p66018li7ah44hb00-buildah-0.11/share/go/src/github.com/projectatomic/buildah/.papr.sh: interpreter directive changed from "/bin/bash" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-buildah-0.11.drv-0 in /nix/store/i23a5wmnv7vhjd8p66018li7ah44hb00-buildah-0.11...
/nix/store/q7l6z4gd1h9klwgkcxwa2wfi0wd7g7sz-buildah-0.11-bin
```
