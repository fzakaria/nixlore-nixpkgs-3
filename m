From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncplay: 1.5.2 -> 1.5.3
Date: Tue, 10 Apr 2018 17:21:42 +0000
Message-ID: <38693.c380180797@nixpkgs.nixlore.dev>
In-Reply-To: <38693@nixpkgs.nixlore.dev>
References: <38693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38693#issuecomment-380180797
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38693&attempt_id=83412468-c5a1-441b-a0c7-7d798a213fdb)

Attempted: syncplay

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/506bchc23f6swninhjc3vnjckmfnxhf1-syncplay-1.5.3/lib  /nix/store/506bchc23f6swninhjc3vnjckmfnxhf1-syncplay-1.5.3/bin
patching script interpreter paths in /nix/store/506bchc23f6swninhjc3vnjckmfnxhf1-syncplay-1.5.3
/nix/store/506bchc23f6swninhjc3vnjckmfnxhf1-syncplay-1.5.3/bin/syncplay-server: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/14z9xiiwdnks1pivrv2hml9cflwq2iw3-python-2.7.14/bin/python2"
/nix/store/506bchc23f6swninhjc3vnjckmfnxhf1-syncplay-1.5.3/bin/syncplay: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/14z9xiiwdnks1pivrv2hml9cflwq2iw3-python-2.7.14/bin/python2"
/nix/store/506bchc23f6swninhjc3vnjckmfnxhf1-syncplay-1.5.3/lib/syncplay/syncplayServer.py: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/14z9xiiwdnks1pivrv2hml9cflwq2iw3-python-2.7.14/bin/python2"
/nix/store/506bchc23f6swninhjc3vnjckmfnxhf1-syncplay-1.5.3/lib/syncplay/syncplayClient.py: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/14z9xiiwdnks1pivrv2hml9cflwq2iw3-python-2.7.14/bin/python2"
checking for references to /build in /nix/store/506bchc23f6swninhjc3vnjckmfnxhf1-syncplay-1.5.3...
wrapping `/nix/store/506bchc23f6swninhjc3vnjckmfnxhf1-syncplay-1.5.3/bin/syncplay'...
wrapping `/nix/store/506bchc23f6swninhjc3vnjckmfnxhf1-syncplay-1.5.3/bin/syncplay-server'...
/nix/store/506bchc23f6swninhjc3vnjckmfnxhf1-syncplay-1.5.3
```
