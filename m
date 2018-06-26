From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2-cutter: 1.3 -> 1.4
Date: Tue, 26 Jun 2018 13:59:05 +0000
Message-ID: <42572.c400319000@nixpkgs.nixlore.dev>
In-Reply-To: <42572@nixpkgs.nixlore.dev>
References: <42572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42572#issuecomment-400319000
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

r2 works if I run it like this: 

```console
$ nix run --store $HOME/test-store -f channel:nixos-unstable radare2 -c r2 --version
```

But not like this:
```console
$ nix run  -f channel:nixos-unstable radare2  -c r2 --version
```

So a)looks like r2 bug, if anything and b)seems to definitely be related to my environment somehow.

If this looks good to you, please merge :).  I'll debug this separately and file issue(s) as appropriate or not :).
