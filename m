From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogs: 0.11.53 -> 0.11.66
Date: Thu, 20 Sep 2018 22:50:03 +0000
Message-ID: <47073.c423359206@nixpkgs.nixlore.dev>
In-Reply-To: <47073@nixpkgs.nixlore.dev>
References: <47073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47073#issuecomment-423359206
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47073&attempt_id=db4a1386-498d-4934-8df9-81476d15c532)

Attempted: gogs

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
shrinking RPATHs of ELF executables and libraries in /nix/store/nfh4qys0ljnjaf8g9v4v57kqs11h9ga0-gogs-0.11.66-data
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/nfh4qys0ljnjaf8g9v4v57kqs11h9ga0-gogs-0.11.66-data
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
checking for references to /build in /nix/store/nfh4qys0ljnjaf8g9v4v57kqs11h9ga0-gogs-0.11.66-data...
/nix/store/x4scnlyhirm6a58r19y9dvlpxlah8vc2-gogs-0.11.66-bin
```
