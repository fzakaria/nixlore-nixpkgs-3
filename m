From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ycmd: 2019-09-19 -> 2020-02-22
Date: Thu, 27 Feb 2020 20:27:26 +0000
Message-ID: <81034.c592161034@nixpkgs.nixlore.dev>
In-Reply-To: <81034@nixpkgs.nixlore.dev>
References: <81034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81034#issuecomment-592161034
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The diff looks good, but does last commit need to go with ycmd update? It looks like it touches quite some things beside ycmd

Assuming that `vimPlugins` is to be updated with PRs pertaining to any packages in the set, then yes. 

I know we need to update the set for plugin additions, though I’m not sure about plugin updates. 
[Vim Section Docs](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/vim.section.md)

This is assuming that the change for dropping python2 support for youcompleteme should be done in this PR, anyway.
As YCMD is a dependency of YCM, I felt this was acceptable.
