From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doitlive: 3.0.3 -> 4.0.1
Date: Mon, 24 Sep 2018 11:06:00 +0000
Message-ID: <46668.c423939786@nixpkgs.nixlore.dev>
In-Reply-To: <46668@nixpkgs.nixlore.dev>
References: <46668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46668#issuecomment-423939786
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46668&attempt_id=1a17e0f6-27ed-45e3-93a6-bc6ddeeca53e)

Attempted: doitlive, python27Packages.click-didyoumean, python27Packages.shellingham, python36Packages.click-completion, python36Packages.click-didyoumean, python36Packages.shellingham

The following builds were skipped because they don't evaluate on x86_64-linux: python27Packages.click-completion

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/25rb64jn44zlpv38w0h9zq43y8sz8bph-doitlive-4.0.1/lib  /nix/store/25rb64jn44zlpv38w0h9zq43y8sz8bph-doitlive-4.0.1/bin
patching script interpreter paths in /nix/store/25rb64jn44zlpv38w0h9zq43y8sz8bph-doitlive-4.0.1
checking for references to /build in /nix/store/25rb64jn44zlpv38w0h9zq43y8sz8bph-doitlive-4.0.1...
wrapping `/nix/store/25rb64jn44zlpv38w0h9zq43y8sz8bph-doitlive-4.0.1/bin/doitlive'...
/nix/store/25rb64jn44zlpv38w0h9zq43y8sz8bph-doitlive-4.0.1
/nix/store/klpz163d80lyv7x2ihy7zlh2k8487nc7-python2.7-click-didyoumean-0.0.3
/nix/store/hzg5phgxa954p7mrbgsgc32ap2k3dyaj-python2.7-shellingham-1.2.6
/nix/store/sbjb5lc0xvw01gara85s31ckjj0a0cgn-python3.6-click-completion-0.4.1
/nix/store/388lx4i6chrrrcc5h4amjd95g924i9gn-python3.6-click-didyoumean-0.0.3
/nix/store/fwjdbg5qn7nwbn2iybz7f20ylpk4g5sm-python3.6-shellingham-1.2.6
```
