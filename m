From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleuthkit: 4.6.0 -> 4.6.1
Date: Fri, 11 May 2018 07:21:38 +0000
Message-ID: <40319.c388282939@nixpkgs.nixlore.dev>
In-Reply-To: <40319@nixpkgs.nixlore.dev>
References: <40319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40319#issuecomment-388282939
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40319&attempt_id=14a9f798-3158-4c83-9c86-eae2c54df885)

Attempted: sleuthkit

Partial log (click to expand)
```
gzipping man pages under /nix/store/vasw6l24n93r6iihqlx246f5lzbblzyl-sleuthkit-4.6.1/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vasw6l24n93r6iihqlx246f5lzbblzyl-sleuthkit-4.6.1/lib  /nix/store/vasw6l24n93r6iihqlx246f5lzbblzyl-sleuthkit-4.6.1/bin
patching script interpreter paths in /nix/store/vasw6l24n93r6iihqlx246f5lzbblzyl-sleuthkit-4.6.1
basename: invalid option -- 'w'
Try 'basename --help' for more information.
basename: invalid option -- 'w'
Try 'basename --help' for more information.
checking for references to /build in /nix/store/vasw6l24n93r6iihqlx246f5lzbblzyl-sleuthkit-4.6.1...
/nix/store/vasw6l24n93r6iihqlx246f5lzbblzyl-sleuthkit-4.6.1
```
