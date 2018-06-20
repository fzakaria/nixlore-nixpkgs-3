From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 4.10.0 -> 5.0.0
Date: Wed, 20 Jun 2018 19:23:16 +0000
Message-ID: <42306.c398866863@nixpkgs.nixlore.dev>
In-Reply-To: <42306@nixpkgs.nixlore.dev>
References: <42306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42306#issuecomment-398866863
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42306&attempt_id=367bc211-849d-4047-9f8a-7e359dd20a20)

Attempted: mattermost

Partial log (click to expand)
```
/nix/store/bv1lb61yyw2qrszplzm8wi4zz20f8i9i-mattermost-server-5.0.0/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/pelletier/go-toml/test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/bash"
/nix/store/bv1lb61yyw2qrszplzm8wi4zz20f8i9i-mattermost-server-5.0.0/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/pelletier/go-toml/fuzz.sh: interpreter directive changed from " /bin/sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
/nix/store/bv1lb61yyw2qrszplzm8wi4zz20f8i9i-mattermost-server-5.0.0/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/lib/pq/.travis.sh: interpreter directive changed from "/bin/bash" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/bash"
/nix/store/bv1lb61yyw2qrszplzm8wi4zz20f8i9i-mattermost-server-5.0.0/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/mattermost/gorp/test_all.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/bash -e"
/nix/store/bv1lb61yyw2qrszplzm8wi4zz20f8i9i-mattermost-server-5.0.0/share/go/src/github.com/mattermost/mattermost-server/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/bash"
/nix/store/bv1lb61yyw2qrszplzm8wi4zz20f8i9i-mattermost-server-5.0.0/share/go/src/github.com/mattermost/mattermost-server/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/bv1lb61yyw2qrszplzm8wi4zz20f8i9i-mattermost-server-5.0.0...
building '/nix/store/0hh839j8dqii0jkhgxzxikqvzhxkcwzn-mattermost-5.0.0.drv'...
created 6 symlinks in user environment
/nix/store/vzr7h9s973jkrz0h9s8m1qgwdly02rzk-mattermost-5.0.0
```
