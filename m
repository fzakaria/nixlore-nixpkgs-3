From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A per-user configuration.nix
Date: Sun, 13 Nov 2016 18:52:07 +0000
Message-ID: <3990.c260204208@nixpkgs.nixlore.dev>
In-Reply-To: <3990@nixpkgs.nixlore.dev>
References: <3990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3990#issuecomment-260204208
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat, i need to

``` shell
source ${pkgs.gitAndTools.gitFull}/share/git/contrib/completion/git-prompt.sh
```

somewhere for a given user.  I do not know how to do it in `.bashrc`, but even if it is possible, i do not think this would be a proper solution.  Besides, i am sharing my home folder between NixOS and Ubuntu.
