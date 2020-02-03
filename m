From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] firefoxPackages.tor-browser: 8.5.6 -> 9.0.4
Date: Mon, 03 Feb 2020 10:58:39 +0000
Message-ID: <77507.c581356119@nixpkgs.nixlore.dev>
In-Reply-To: <77507@nixpkgs.nixlore.dev>
References: <77507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77507#issuecomment-581356119
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you expect me to do, then?

This branch with the patch by @vcunat works perfectly (thanks, @vcunat, btw). I'm using it. It is still the latest version of Tor Browser. The thing is still "tor-browser without the bundle part", IMHO, since all those patches still do exactly the same thing as before, the new patch simply disables tor-launcher somewhat improperly (an upstream ticked was made, reference added with the new commit). If you want it to be named something else: feel free, the branch is open to edits, as it is, that suggestion is not actionable. Demonstrating other users is not actionable. Code review is not actionable either, I did review those patches before myself, they didn't change in this version, the new patch was made by me, I read all the related code, can I prove any of it? no, neither could you. Since we can't force anyone into anything (like confessing about using this, or into doing code review) I don't know what you want here.

As to the last point, obviously, I'm against removing anything, in particular #79115. The code needed to support those versions is tiny compared to the space that would be needed to keep two separate almost full-system closures (firefox is the largest package on my system) when you need to install them, so using an older nixpkgs is not a good option, IMHO.
