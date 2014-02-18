From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Appending text to the version of package to indicate a variation
Date: Tue, 18 Feb 2014 20:21:40 +0000
Message-ID: <1756.c35428875@nixpkgs.nixlore.dev>
In-Reply-To: <1756@nixpkgs.nixlore.dev>
References: <1756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1756#issuecomment-35428875
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @edolstra 

Sure, I'm all for both functions serving different needs, but I believe the question of different software package is a huge UX problem since packages like python, git, vim, emacs and others take place.

For example vim has a mixed variant in the wild:

```
vim-7.4.131
vimb-2.2
vimb-2.2-with-plugins
vimprobable2-1.2.1
vimprobable2-1.2.1-with-plugins
vim_configurable-7.4.23
vim_configurable-7.4.23
```
