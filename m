From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initrd: Fixed to include/use modprobe config files
Date: Sun, 24 Aug 2014 14:36:10 +0000
Message-ID: <3505.c53195303@nixpkgs.nixlore.dev>
In-Reply-To: <3505@nixpkgs.nixlore.dev>
References: <3505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3505#issuecomment-53195303
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is causing the increased size (from within the initrd):

```
$ du -sh nix/store/nn6c00k5d5fn4bjhyfq8yi7v6ql8lg49-linux-3.12.26/lib/modules/3.12.26 
156M    nix/store/nn6c00k5d5fn4bjhyfq8yi7v6ql8lg49-linux-3.12.26/lib/modules/3.12.26
```
