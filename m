From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulp: init at 1.6.0
Date: Mon, 29 Jan 2018 16:51:30 +0000
Message-ID: <34382.r92273771@nixpkgs.nixlore.dev>
In-Reply-To: <34382@nixpkgs.nixlore.dev>
References: <34382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34382#pullrequestreview-92273771
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34382)

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/i1zz228nl3bljcbb83fq0rq7lr7nvv4y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fcki67zjafrnzv075anndaxmpqwh2syw-python2.7-PuLP-1.6.8/lib  /nix/store/fcki67zjafrnzv075anndaxmpqwh2syw-python2.7-PuLP-1.6.8/bin
wrapping `/nix/store/qvg2f9s42acjx25zisrdpvzjms1vkqcp-python3.6-PuLP-1.6.8/bin/pulptest'...
wrapping `/nix/store/qvg2f9s42acjx25zisrdpvzjms1vkqcp-python3.6-PuLP-1.6.8/bin/pulpdoctest'...
patching script interpreter paths in /nix/store/fcki67zjafrnzv075anndaxmpqwh2syw-python2.7-PuLP-1.6.8
wrapping `/nix/store/fcki67zjafrnzv075anndaxmpqwh2syw-python2.7-PuLP-1.6.8/bin/pulptest'...
wrapping `/nix/store/fcki67zjafrnzv075anndaxmpqwh2syw-python2.7-PuLP-1.6.8/bin/pulpdoctest'...
/nix/store/fcki67zjafrnzv075anndaxmpqwh2syw-python2.7-PuLP-1.6.8
/nix/store/qvg2f9s42acjx25zisrdpvzjms1vkqcp-python3.6-PuLP-1.6.8
```
