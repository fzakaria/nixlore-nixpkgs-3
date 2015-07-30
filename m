From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entr: init at 3.2
Date: Thu, 30 Jul 2015 14:09:37 +0000
Message-ID: <8937.c126341403@nixpkgs.nixlore.dev>
In-Reply-To: <8937@nixpkgs.nixlore.dev>
References: <8937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8937#issuecomment-126341403
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cheecheeo:

```
$ readlink `which nix-env`
/nix/store/j4l4qgp8ggpjr4flxn06j38lqym3d1ci-nix-1.9/bin/nix-env
```

No stray `/bin/echo` on your (build) system? Are you using NixOS or Nix on x?

After a(n admittedly cursory) glance through the build directory (`--keep-failed`), I can't see how that `@/bin/echo` call could be avoided.
