From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add licenses
Date: Wed, 12 Sep 2018 21:34:26 +0000
Message-ID: <46581.c420805695@nixpkgs.nixlore.dev>
In-Reply-To: <46581@nixpkgs.nixlore.dev>
References: <46581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46581#issuecomment-420805695
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46581&attempt_id=2f0b6bb2-e2fa-4549-b472-ebe61979f29f)

Attempted: dd_rescue

Partial log (click to expand)
```
/nix/store/qd34ikb2d35rgz23d3s8cm4ky90j7dwn-dd_rescue-1.99.8/bin/dd_rhelp: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/qd34ikb2d35rgz23d3s8cm4ky90j7dwn-dd_rescue-1.99.8/share/dd_rescue/dd_rhelp-0.3.0/dd_rhelp: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/qd34ikb2d35rgz23d3s8cm4ky90j7dwn-dd_rescue-1.99.8/share/dd_rescue/dd_rhelp-0.3.0/test/mock/summary/dd_rescue: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/qd34ikb2d35rgz23d3s8cm4ky90j7dwn-dd_rescue-1.99.8/share/dd_rescue/dd_rhelp-0.3.0/test/mock/eof/dd_rescue: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/qd34ikb2d35rgz23d3s8cm4ky90j7dwn-dd_rescue-1.99.8/share/dd_rescue/dd_rhelp-0.3.0/test/mock/einval/dd_rescue: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/qd34ikb2d35rgz23d3s8cm4ky90j7dwn-dd_rescue-1.99.8/share/dd_rescue/dd_rhelp-0.3.0/test/mock/ending/dd_rescue: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/qd34ikb2d35rgz23d3s8cm4ky90j7dwn-dd_rescue-1.99.8/share/dd_rescue/dd_rhelp-0.3.0/dd_rhelp.test: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/qd34ikb2d35rgz23d3s8cm4ky90j7dwn-dd_rescue-1.99.8...
moving /nix/store/qd34ikb2d35rgz23d3s8cm4ky90j7dwn-dd_rescue-1.99.8/lib64/* to /nix/store/qd34ikb2d35rgz23d3s8cm4ky90j7dwn-dd_rescue-1.99.8/lib
/nix/store/qd34ikb2d35rgz23d3s8cm4ky90j7dwn-dd_rescue-1.99.8
```
