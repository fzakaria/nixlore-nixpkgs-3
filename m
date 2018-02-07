From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grv: 0.1.1 -> 0.1.2
Date: Wed, 07 Feb 2018 21:26:15 +0000
Message-ID: <34711.c363916060@nixpkgs.nixlore.dev>
In-Reply-To: <34711@nixpkgs.nixlore.dev>
References: <34711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34711#issuecomment-363916060
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34711&attempt_id=b89e7bc6-9a87-4f9c-bb93-881ecc6cbb19)

Partial log (click to expand)
```
/nix/store/nbdygkvq4ymmq4gggzhghp452l58lv25-grv-0.1.2/share/go/src/github.com/rgburke/grv/cmd/grv/vendor/gopkg.in/libgit2/git2go.v25/script/build-libgit2-static.sh: interpreter directive changed from "/bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
/nix/store/nbdygkvq4ymmq4gggzhghp452l58lv25-grv-0.1.2/share/go/src/github.com/rgburke/grv/cmd/grv/vendor/gopkg.in/libgit2/git2go.v25/script/install-libgit2.sh: interpreter directive changed from "/bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
/nix/store/nbdygkvq4ymmq4gggzhghp452l58lv25-grv-0.1.2/share/go/src/github.com/rgburke/grv/cmd/grv/vendor/gopkg.in/libgit2/git2go.v25/vendor/libgit2/examples/test/test-rev-list.sh: interpreter directive changed from "/bin/bash" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash"
/nix/store/nbdygkvq4ymmq4gggzhghp452l58lv25-grv-0.1.2/share/go/src/github.com/rgburke/grv/cmd/grv/vendor/gopkg.in/libgit2/git2go.v25/vendor/libgit2/script/appveyor-mingw.sh: interpreter directive changed from "/bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
/nix/store/nbdygkvq4ymmq4gggzhghp452l58lv25-grv-0.1.2/share/go/src/github.com/rgburke/grv/cmd/grv/vendor/gopkg.in/libgit2/git2go.v25/vendor/libgit2/script/cibuild.sh: interpreter directive changed from "/bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
/nix/store/nbdygkvq4ymmq4gggzhghp452l58lv25-grv-0.1.2/share/go/src/github.com/rgburke/grv/cmd/grv/vendor/gopkg.in/libgit2/git2go.v25/vendor/libgit2/script/coverity.sh: interpreter directive changed from "/bin/bash" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash"
/nix/store/nbdygkvq4ymmq4gggzhghp452l58lv25-grv-0.1.2/share/go/src/github.com/rgburke/grv/cmd/grv/vendor/gopkg.in/libgit2/git2go.v25/vendor/libgit2/script/install-deps-osx.sh: interpreter directive changed from "/bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
/nix/store/nbdygkvq4ymmq4gggzhghp452l58lv25-grv-0.1.2/share/go/src/github.com/rgburke/grv/cmd/grv/vendor/gopkg.in/libgit2/git2go.v25/vendor/libgit2/tests/resources/template/hooks/update.sample: interpreter directive changed from "/bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-grv-0.1.2.drv-0 in /nix/store/nbdygkvq4ymmq4gggzhghp452l58lv25-grv-0.1.2...
/nix/store/bjn55ak43mahs2lrszhqzv5k7gb5r0i5-grv-0.1.2-bin
```
