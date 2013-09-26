From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.YouCompleteMe: update to ee12530df0
Date: Thu, 26 Sep 2013 19:36:55 +0000
Message-ID: <1012.c25196790@nixpkgs.nixlore.dev>
In-Reply-To: <1012@nixpkgs.nixlore.dev>
References: <1012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1012#issuecomment-25196790
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay we are talking about completly different things, while yours are way
more relavant for this thread. I have very little knowledge about vim,
especially about vim pacakges managers. I was taking more about general
solution for all pacakages how packages could be updated, without putting
inline comments, with using configuration managment parsers+editors like
augeas. I can also now see the problems with vim packages and why this
method is used, it was just my misunderstanding, i appriciate what you made
for vim in general.

I will write augeas rules for nix expression and maybe this will be usefull
for you for automatic updating.

So should we close this pull request and you will update YouCompleteMe?

On Thu, Sep 26, 2013 at 6:16 PM, Marc Weber notifications@github.comwrote:

> Nix expression could be parsed in a tree like representation and then also
> edited like that(that's what augeas do).
> 
> You don't expect me to understand what you mean.
> 
> There are some things that you might not know yet. There is not only
> nixos. There are also other distribution systems. They all have to share
> the same "patches" for Vim.
> 
> I'm talking about a lot of trivial patches like this:
> 
> https://github.com/MarcWeber/vim-addon-manager-known-repositories/blob/master/db/patchinfo.vim
> 
> https://github.com/MarcWeber/vim-addon-manager-known-repositories/blob/master/db/scmsources.vim
> 
> Pay attention to the "runtimepath" AddCopyHook and dependencies lines.
> 
> Ideally this information along with which packages are obviously outdated
> for whatever reason
> should be in a common place. I agree that VAM-kr is not the best one.
> 
> If you talk about YouCompleteMe there is a github repository. Other
> plugins don't have a github repositories.
> We patched vim.sf.net so that we can get latest source urls from
> vim.sf.net of all of those plugins. See perl script which is in VAM-kr
> repository.
> 
> Can you contact me on irc, please?
> Also try deleting the text you don't reply to next time.
> 
> Me and ZyX we've spent _a lot of time_ trying to get things working. Time
> I'd would have liked spent on other topics.
> So I'm interested in either making others join us, or us join others to
> keep workload low.
> 
> https://code.google.com/p/windows-package-manager/ is another project
> which would be interested in packaging vim plugins.
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/1012#issuecomment-25181243
> .
