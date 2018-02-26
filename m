From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul: 0.9.3 -> 1.0.6
Date: Mon, 26 Feb 2018 02:12:56 +0000
Message-ID: <35602.c368370614@nixpkgs.nixlore.dev>
In-Reply-To: <35602@nixpkgs.nixlore.dev>
References: <35602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35602#issuecomment-368370614
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35602&attempt_id=a8d57438-efe8-4b08-830b-d54d924d70e8)

Partial log (click to expand)
```
/nix/store/71wbnia2cd886pm7h0jjzjxbdhh363v5-consul-1.0.6/share/go/src/github.com/hashicorp/consul/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/71wbnia2cd886pm7h0jjzjxbdhh363v5-consul-1.0.6/share/go/src/github.com/hashicorp/consul/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/71wbnia2cd886pm7h0jjzjxbdhh363v5-consul-1.0.6/share/go/src/github.com/hashicorp/consul/vendor/github.com/hashicorp/go-discover/provider/digitalocean/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash -e"
/nix/store/71wbnia2cd886pm7h0jjzjxbdhh363v5-consul-1.0.6/share/go/src/github.com/hashicorp/consul/vendor/github.com/hashicorp/go-discover/provider/gce/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/71wbnia2cd886pm7h0jjzjxbdhh363v5-consul-1.0.6/share/go/src/github.com/hashicorp/consul/vendor/github.com/hashicorp/go-discover/provider/gce/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/71wbnia2cd886pm7h0jjzjxbdhh363v5-consul-1.0.6/share/go/src/github.com/hashicorp/consul/vendor/github.com/hashicorp/go-discover/provider/gce/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash -e"
/nix/store/71wbnia2cd886pm7h0jjzjxbdhh363v5-consul-1.0.6/share/go/src/github.com/hashicorp/consul/vendor/github.com/hashicorp/memberlist/tag.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/71wbnia2cd886pm7h0jjzjxbdhh363v5-consul-1.0.6/share/go/src/github.com/hashicorp/consul/vendor/github.com/golang/protobuf/ptypes/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash -e"
/nix/store/71wbnia2cd886pm7h0jjzjxbdhh363v5-consul-1.0.6/share/go/src/github.com/hashicorp/consul/vendor/github.com/posener/complete/test.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/9174xp5imvrsz87x0ba76z3935gaxswd-consul-1.0.6-bin
```
