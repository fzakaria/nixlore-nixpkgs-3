From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.2.1 -> 5.2.2
Date: Wed, 25 Jul 2018 15:45:02 +0000
Message-ID: <44093.c407800950@nixpkgs.nixlore.dev>
In-Reply-To: <44093@nixpkgs.nixlore.dev>
References: <44093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44093#issuecomment-407800950
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44093&attempt_id=3ec79a23-da92-4b8c-b954-b9a74d72501c)

Attempted: grafana

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/krzpwrhw9q73wfsw0vrm7rkvynj9c3sp-grafana-5.2.2-bin
shrinking /nix/store/krzpwrhw9q73wfsw0vrm7rkvynj9c3sp-grafana-5.2.2-bin/bin/grafana-server
shrinking /nix/store/krzpwrhw9q73wfsw0vrm7rkvynj9c3sp-grafana-5.2.2-bin/bin/build
shrinking /nix/store/krzpwrhw9q73wfsw0vrm7rkvynj9c3sp-grafana-5.2.2-bin/bin/grafana-cli
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/krzpwrhw9q73wfsw0vrm7rkvynj9c3sp-grafana-5.2.2-bin/bin
patching script interpreter paths in /nix/store/krzpwrhw9q73wfsw0vrm7rkvynj9c3sp-grafana-5.2.2-bin
checking for references to /build in /nix/store/krzpwrhw9q73wfsw0vrm7rkvynj9c3sp-grafana-5.2.2-bin...
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
/nix/store/krzpwrhw9q73wfsw0vrm7rkvynj9c3sp-grafana-5.2.2-bin
```
