From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [SECURITY] Update git to 2.1.4
Date: Fri, 19 Dec 2014 19:57:21 +0000
Message-ID: <5397.c67688889@nixpkgs.nixlore.dev>
In-Reply-To: <5397@nixpkgs.nixlore.dev>
References: <5397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5397#issuecomment-67688889
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dysinger Can you show me how you got `error: attribute ‘sourcemap’ in selection path ‘vimPlugins.sourcemap.vim’ not found`?

When I `nix-env -f . -iA git`, it built and installed fine:

```
$ git version
git version 2.1.4
$ which git
/home/tom/.nix-profile/bin/git
$ ls -l /home/tom/.nix-profile/bin/git
lrwxrwxrwx 1 tom tom 61 Jan  1  1970 /home/tom/.nix-profile/bin/git -> /nix/store/4qh8anh4phwx3gmrn2k49zh5xbkn49ir-git-2.1.4/bin/git
```
