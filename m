From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncplay: 1.5.0 -> 1.5.2
Date: Fri, 09 Mar 2018 21:59:43 +0000
Message-ID: <36697.c371957200@nixpkgs.nixlore.dev>
In-Reply-To: <36697@nixpkgs.nixlore.dev>
References: <36697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36697#issuecomment-371957200
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36697&attempt_id=c1b947a0-cd79-4d7e-984b-d3d78fb3b4fe)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/fv99bpgcg1jkcrbrqb7i119xs848x6nz-syncplay-1.5.2/lib  /nix/store/fv99bpgcg1jkcrbrqb7i119xs848x6nz-syncplay-1.5.2/bin
patching script interpreter paths in /nix/store/fv99bpgcg1jkcrbrqb7i119xs848x6nz-syncplay-1.5.2
/nix/store/fv99bpgcg1jkcrbrqb7i119xs848x6nz-syncplay-1.5.2/bin/syncplay-server: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/5crgsfgy8n7v50hrihx4mhxdqa01nrmw-python-2.7.14/bin/python2"
/nix/store/fv99bpgcg1jkcrbrqb7i119xs848x6nz-syncplay-1.5.2/bin/syncplay: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/5crgsfgy8n7v50hrihx4mhxdqa01nrmw-python-2.7.14/bin/python2"
/nix/store/fv99bpgcg1jkcrbrqb7i119xs848x6nz-syncplay-1.5.2/lib/syncplay/syncplayServer.py: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/5crgsfgy8n7v50hrihx4mhxdqa01nrmw-python-2.7.14/bin/python2"
/nix/store/fv99bpgcg1jkcrbrqb7i119xs848x6nz-syncplay-1.5.2/lib/syncplay/syncplayClient.py: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/5crgsfgy8n7v50hrihx4mhxdqa01nrmw-python-2.7.14/bin/python2"
checking for references to /build in /nix/store/fv99bpgcg1jkcrbrqb7i119xs848x6nz-syncplay-1.5.2...
wrapping `/nix/store/fv99bpgcg1jkcrbrqb7i119xs848x6nz-syncplay-1.5.2/bin/syncplay'...
wrapping `/nix/store/fv99bpgcg1jkcrbrqb7i119xs848x6nz-syncplay-1.5.2/bin/syncplay-server'...
/nix/store/fv99bpgcg1jkcrbrqb7i119xs848x6nz-syncplay-1.5.2
```
