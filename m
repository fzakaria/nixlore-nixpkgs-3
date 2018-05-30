From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mininet: init at 2.3.0d4
Date: Wed, 30 May 2018 15:19:45 +0000
Message-ID: <41261.c393203008@nixpkgs.nixlore.dev>
In-Reply-To: <41261@nixpkgs.nixlore.dev>
References: <41261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41261#issuecomment-393203008
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41261&attempt_id=f45cde6b-8681-40ba-b18f-9aeb9c6432ec)

Attempted: mininet

Partial log (click to expand)
```
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4h7irshnf59mlaakk5bqn6966zcq84q8-mininet-2.2.2/bin
patching script interpreter paths in /nix/store/4h7irshnf59mlaakk5bqn6966zcq84q8-mininet-2.2.2
checking for references to /build in /nix/store/4h7irshnf59mlaakk5bqn6966zcq84q8-mininet-2.2.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/ajv98qg1hn2sdil2isllqlaaj8c5iin3-mininet-2.2.2-py
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ajv98qg1hn2sdil2isllqlaaj8c5iin3-mininet-2.2.2-py/lib  /nix/store/ajv98qg1hn2sdil2isllqlaaj8c5iin3-mininet-2.2.2-py/bin
patching script interpreter paths in /nix/store/ajv98qg1hn2sdil2isllqlaaj8c5iin3-mininet-2.2.2-py
checking for references to /build in /nix/store/ajv98qg1hn2sdil2isllqlaaj8c5iin3-mininet-2.2.2-py...
/nix/store/4h7irshnf59mlaakk5bqn6966zcq84q8-mininet-2.2.2
```
