From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] torch: add expression for Torch7 the machine-learning framework
Date: Tue, 29 Mar 2016 13:49:21 +0000
Message-ID: <13913.c202901521@nixpkgs.nixlore.dev>
In-Reply-To: <13913@nixpkgs.nixlore.dev>
References: <13913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13913#issuecomment-202901521
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I merged & built this locally; it works, but I get these warnings during the build of torch-repl:

```
sh: /nix/store/acqx4m997cvnc9d5ylgfiryvz3p2kiwb-trepl/bin/lua: No such file or directory
No existing manifest. Attempting to rebuild...
Missing dependency for trepl scm-1: penlight scm-1
Missing dependency for trepl scm-1: torch scm-1
Missing dependency for trepl scm-1: penlight scm-1
Missing dependency for trepl scm-1: torch scm-1
Updating manifest for /nix/store/acqx4m997cvnc9d5ylgfiryvz3p2kiwb-trepl/lib/luarocks/rocks
```

Is this just noise or do they indicate a problem with the build recipe? If not, I'm happy to merge this, seeing that it at least builds & runs for me.
