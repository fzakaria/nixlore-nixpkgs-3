From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomuks: init at 2018-05-16
Date: Wed, 16 May 2018 18:55:00 +0000
Message-ID: <40510.c389627973@nixpkgs.nixlore.dev>
In-Reply-To: <40510@nixpkgs.nixlore.dev>
References: <40510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40510#issuecomment-389627973
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40510&attempt_id=74835545-0954-4a3f-b431-c36d2a97492f)

Attempted: gomuks

Partial log (click to expand)
```
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/rqdg6bivxsixpjrkxx0w3fv5b974n3mz-gomuks-2018-05-16
/nix/store/rqdg6bivxsixpjrkxx0w3fv5b974n3mz-gomuks-2018-05-16/share/go/src/maunium.net/go/gomuks/scripts/build: interpreter directive changed from "/bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/rqdg6bivxsixpjrkxx0w3fv5b974n3mz-gomuks-2018-05-16/share/go/src/maunium.net/go/gomuks/scripts/ci: interpreter directive changed from "/bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/rqdg6bivxsixpjrkxx0w3fv5b974n3mz-gomuks-2018-05-16/share/go/src/maunium.net/go/gomuks/scripts/coverage: interpreter directive changed from "/bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/rqdg6bivxsixpjrkxx0w3fv5b974n3mz-gomuks-2018-05-16/share/go/src/maunium.net/go/gomuks/scripts/lint: interpreter directive changed from "/bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/rqdg6bivxsixpjrkxx0w3fv5b974n3mz-gomuks-2018-05-16/share/go/src/maunium.net/go/gomuks/scripts/package: interpreter directive changed from "/bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/rqdg6bivxsixpjrkxx0w3fv5b974n3mz-gomuks-2018-05-16/share/go/src/maunium.net/go/gomuks/vendor/maunium.net/go/tcell/terminfo/mkdatabase.sh: interpreter directive changed from "/bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/rqdg6bivxsixpjrkxx0w3fv5b974n3mz-gomuks-2018-05-16...
/nix/store/9aib2xwhfky1g25352ycp4rykra32z3l-gomuks-2018-05-16-bin
```
