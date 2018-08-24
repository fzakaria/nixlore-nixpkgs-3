From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mblaze: 0.3.2 -> 0.4
Date: Fri, 24 Aug 2018 08:08:43 +0000
Message-ID: <45555.c415685753@nixpkgs.nixlore.dev>
In-Reply-To: <45555@nixpkgs.nixlore.dev>
References: <45555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45555#issuecomment-415685753
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45555&attempt_id=2100c6f1-270b-4476-8c96-550fa4bd399e)

Attempted: mblaze

Partial log (click to expand)
```
strip is /nix/store/vvbmqsh5ikrxkiwj71dwfbzcwf4bfav8-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/iqfwq8caikh6igwh4ra74qizi42jcl6d-mblaze-0.4/bin
patching script interpreter paths in /nix/store/iqfwq8caikh6igwh4ra74qizi42jcl6d-mblaze-0.4
/nix/store/iqfwq8caikh6igwh4ra74qizi42jcl6d-mblaze-0.4/bin/mless: interpreter directive changed from "/bin/sh" to "/nix/store/dmgydn3x7ayd7rpfdqw8nrw0z93w549d-bash-4.4-p23/bin/sh"
/nix/store/iqfwq8caikh6igwh4ra74qizi42jcl6d-mblaze-0.4/bin/mcom: interpreter directive changed from "/bin/sh" to "/nix/store/dmgydn3x7ayd7rpfdqw8nrw0z93w549d-bash-4.4-p23/bin/sh"
/nix/store/iqfwq8caikh6igwh4ra74qizi42jcl6d-mblaze-0.4/bin/mmkdir: interpreter directive changed from "/bin/sh" to "/nix/store/dmgydn3x7ayd7rpfdqw8nrw0z93w549d-bash-4.4-p23/bin/sh"
/nix/store/iqfwq8caikh6igwh4ra74qizi42jcl6d-mblaze-0.4/bin/mquote: interpreter directive changed from "/bin/sh" to "/nix/store/dmgydn3x7ayd7rpfdqw8nrw0z93w549d-bash-4.4-p23/bin/sh"
/nix/store/iqfwq8caikh6igwh4ra74qizi42jcl6d-mblaze-0.4/bin/mcolor: interpreter directive changed from "/usr/bin/awk -f" to "/nix/store/bbz18g9g4n8cnppi64irlzshcyqzjc3v-gawk-4.2.1/bin/awk -f"
/nix/store/iqfwq8caikh6igwh4ra74qizi42jcl6d-mblaze-0.4/bin/museragent: interpreter directive changed from "/bin/sh" to "/nix/store/dmgydn3x7ayd7rpfdqw8nrw0z93w549d-bash-4.4-p23/bin/sh"
/nix/store/iqfwq8caikh6igwh4ra74qizi42jcl6d-mblaze-0.4
```
