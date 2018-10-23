From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube-prompt: init at 1.0.4
Date: Tue, 23 Oct 2018 07:07:51 +0000
Message-ID: <48614.c432121595@nixpkgs.nixlore.dev>
In-Reply-To: <48614@nixpkgs.nixlore.dev>
References: <48614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48614#issuecomment-432121595
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48614&attempt_id=c11ae962-02a6-4bce-a638-c9c9bf8d5f40)

Attempted: kube-prompt

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sbklb7hf1f9sjpv2xaxnxr8cf02fxy7k-kube-prompt-1.0.4-bin
shrinking /nix/store/sbklb7hf1f9sjpv2xaxnxr8cf02fxy7k-kube-prompt-1.0.4-bin/bin/kube-prompt
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sbklb7hf1f9sjpv2xaxnxr8cf02fxy7k-kube-prompt-1.0.4-bin/bin
patching script interpreter paths in /nix/store/sbklb7hf1f9sjpv2xaxnxr8cf02fxy7k-kube-prompt-1.0.4-bin
checking for references to /build in /nix/store/sbklb7hf1f9sjpv2xaxnxr8cf02fxy7k-kube-prompt-1.0.4-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
/nix/store/sbklb7hf1f9sjpv2xaxnxr8cf02fxy7k-kube-prompt-1.0.4-bin
```
