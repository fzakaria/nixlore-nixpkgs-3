From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-iris: 3.24.0 -> 3.25.1
Date: Tue, 28 Aug 2018 08:04:51 +0000
Message-ID: <45695.c416489923@nixpkgs.nixlore.dev>
In-Reply-To: <45695@nixpkgs.nixlore.dev>
References: <45695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45695#issuecomment-416489923
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45695&attempt_id=42c7fe69-d20a-41b8-81f4-4369625e7c1a)

Attempted: mopidy-iris

Partial log (click to expand)
```
/build/Mopidy-Iris-3.25.1
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qng43niym7kmqyfvkzars975mx6dc53c-Mopidy-Iris-3.25.1
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qng43niym7kmqyfvkzars975mx6dc53c-Mopidy-Iris-3.25.1/lib
patching script interpreter paths in /nix/store/qng43niym7kmqyfvkzars975mx6dc53c-Mopidy-Iris-3.25.1
/nix/store/qng43niym7kmqyfvkzars975mx6dc53c-Mopidy-Iris-3.25.1/lib/python2.7/site-packages/mopidy_iris/system.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/qng43niym7kmqyfvkzars975mx6dc53c-Mopidy-Iris-3.25.1...
/nix/store/qng43niym7kmqyfvkzars975mx6dc53c-Mopidy-Iris-3.25.1
```
