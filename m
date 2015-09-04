From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.gitAndTools.gitFull git-2.5.1 broken on OS X 10.10.5 due to swig-3.0.6 not being supported
Date: Fri, 04 Sep 2015 20:06:55 +0000
Message-ID: <9663.c137841785@nixpkgs.nixlore.dev>
In-Reply-To: <9663@nixpkgs.nixlore.dev>
References: <9663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9663#issuecomment-137841785
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can see the git revision when updating the channel, for example.

```
$ nix-channel --update
downloading Nix expressions from ‘https://nixos.org/releases/nixos/15.09/nixos-15.09.189.a30ecea//nixexprs.tar.xz’...
```

Also, it's enough just to look into a channel's root, ``~/.nix-defexpr/channels/`_name_`/.git-revision`.
