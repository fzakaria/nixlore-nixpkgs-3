From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ace: 6.4.8 -> 6.5.0
Date: Mon, 18 Jun 2018 21:30:33 +0000
Message-ID: <42038.c398202255@nixpkgs.nixlore.dev>
In-Reply-To: <42038@nixpkgs.nixlore.dev>
References: <42038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42038#issuecomment-398202255
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42038&attempt_id=57018483-f3fd-404c-a6bf-4adee804fd4d)

Attempted: yarp

Partial log (click to expand)
```
shrinking /nix/store/qkvyi52fw5ajzwz6vg4wrx186mrswfj5-yarp-2.3.70.2/lib/libYARP_name.so.2.3.70.2
shrinking /nix/store/qkvyi52fw5ajzwz6vg4wrx186mrswfj5-yarp-2.3.70.2/lib/libYARP_dev.so.2.3.70.2
shrinking /nix/store/qkvyi52fw5ajzwz6vg4wrx186mrswfj5-yarp-2.3.70.2/lib/libYARP_gsl.so.2.3.70.2
shrinking /nix/store/qkvyi52fw5ajzwz6vg4wrx186mrswfj5-yarp-2.3.70.2/lib/libYARP_sig.so.2.3.70.2
shrinking /nix/store/qkvyi52fw5ajzwz6vg4wrx186mrswfj5-yarp-2.3.70.2/lib/libYARP_OS.so.2.3.70.2
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qkvyi52fw5ajzwz6vg4wrx186mrswfj5-yarp-2.3.70.2/lib  /nix/store/qkvyi52fw5ajzwz6vg4wrx186mrswfj5-yarp-2.3.70.2/bin
patching script interpreter paths in /nix/store/qkvyi52fw5ajzwz6vg4wrx186mrswfj5-yarp-2.3.70.2
checking for references to /build in /nix/store/qkvyi52fw5ajzwz6vg4wrx186mrswfj5-yarp-2.3.70.2...
/nix/store/qkvyi52fw5ajzwz6vg4wrx186mrswfj5-yarp-2.3.70.2
```
