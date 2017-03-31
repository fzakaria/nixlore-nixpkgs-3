From: "3demax" <3demax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can we undeprecate/unlock the wiki?
Date: Fri, 31 Mar 2017 08:06:02 +0000
Message-ID: <22599.c290645418@nixpkgs.nixlore.dev>
In-Reply-To: <22599@nixpkgs.nixlore.dev>
References: <22599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22599#issuecomment-290645418
X-GitHub-Login: 3demax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow. As an observer I would say this is clearly bikeshedding.
And I was disappointed that I couldn't make little corrections in wiki about running NixOS on arm. Worse is that I had to reach to IRC to understand what's going on.
And I will have no problem opening PR to main manual, but I believe that doesn't really belong there.

Lets make this clear, there was only one problem with the wiki: a lot of spam.

Two viable solutions where proposed:
a. Enable Github OAuth. [Here is OAuth2 plugin I have found](https://github.com/Schine/MW-OAuth2Client).
b. Create static wiki and make contributions by PR.

I suggest a plan. It's simple: try (a) and see if it works. Adding auth to existing wiki shouldn't be a big deal.  
If there is still a lot of spam, move to (b)

The emphasis is to **do things and see how it works**. I'm human too and can blast few arguments supporting either of options, but it clearly stopped being worth doing.

So here are my 2 cents: link to plugin for MW to whomever it would be appropriate. @edolstra maybe?
By the time you reach to (b), I'll try to make simple comparison of most popular static sites generators.

I really like ideas behind this project and wiling to stay for a while. Hope this helps.
