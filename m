From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing generated Emacs packages
Date: Mon, 26 Sep 2016 03:12:07 +0000
Message-ID: <18934.c249470571@nixpkgs.nixlore.dev>
In-Reply-To: <18934@nixpkgs.nixlore.dev>
References: <18934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18934#issuecomment-249470571
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, except for the package versions.

Bit of a shame, I thought this was possible but I admit I haven't used nix for an emacs package in a while.

> package.el doesn't build from source, you want to look at package-build.el. The Emacs ecosystem is not setup to do builds from source, but I think Quelpa will do what you want here.

Yes I know. I also know about package-build, it also doesn't do this because of lack of interest I assume. It's why in quelpa I added the ability to do this.

> Yes. I don't intend to change anything about the human-created packages. I'm just talking about the machine-generated package expressions for pure-Elisp packages.

Anyway, thank you for the quick reply! This is all I wanted to know, and I agree with whatever you choose too. :+1:
