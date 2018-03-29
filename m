From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skopeo: 1.28 -> 1.29
Date: Thu, 29 Mar 2018 14:34:16 +0000
Message-ID: <38041.c377254898@nixpkgs.nixlore.dev>
In-Reply-To: <38041@nixpkgs.nixlore.dev>
References: <38041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38041#issuecomment-377254898
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38041&attempt_id=3c4b734c-8952-42d0-bc84-e739997392ad)

Attempted: skopeo

Partial log (click to expand)
```
/nix/store/fg1za1as23dw4mzgzj7i2jrh1fd9pl0a-skopeo-0.1.29/share/go/src/github.com/projectatomic/skopeo/hack/btrfs_tag.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/fg1za1as23dw4mzgzj7i2jrh1fd9pl0a-skopeo-0.1.29/share/go/src/github.com/projectatomic/skopeo/hack/libdm_tag.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/fg1za1as23dw4mzgzj7i2jrh1fd9pl0a-skopeo-0.1.29/share/go/src/github.com/projectatomic/skopeo/hack/make/validate-gofmt: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/fg1za1as23dw4mzgzj7i2jrh1fd9pl0a-skopeo-0.1.29/share/go/src/github.com/projectatomic/skopeo/hack/make/test-integration: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/fg1za1as23dw4mzgzj7i2jrh1fd9pl0a-skopeo-0.1.29/share/go/src/github.com/projectatomic/skopeo/hack/make/validate-vet: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/fg1za1as23dw4mzgzj7i2jrh1fd9pl0a-skopeo-0.1.29/share/go/src/github.com/projectatomic/skopeo/hack/make/validate-lint: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/fg1za1as23dw4mzgzj7i2jrh1fd9pl0a-skopeo-0.1.29/share/go/src/github.com/projectatomic/skopeo/hack/make/validate-git-marks: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/fg1za1as23dw4mzgzj7i2jrh1fd9pl0a-skopeo-0.1.29/share/go/src/github.com/projectatomic/skopeo/hack/make.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /tmp/nix-build-skopeo-0.1.29.drv-0 in /nix/store/fg1za1as23dw4mzgzj7i2jrh1fd9pl0a-skopeo-0.1.29...
/nix/store/qzsxfqyb6xid8bxsz976fnwh7gdl3lhk-skopeo-0.1.29-bin
```
