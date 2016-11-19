From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No such file or directory for dependency
Date: Sat, 19 Nov 2016 19:01:37 +0000
Message-ID: <20555.c261732717@nixpkgs.nixlore.dev>
In-Reply-To: <20555@nixpkgs.nixlore.dev>
References: <20555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20555#issuecomment-261732717
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has gotten a lot more interesting just now:

```
$ nix-env -i irssi
error: opening file ‘/nix/store/pb1fc39m1wkgcqric34hg048gnmzar5j-nix-prefetch-git.drv’: No such file or directory
```
