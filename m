From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use HTTPS for all URLs
Date: Thu, 10 Mar 2016 23:52:43 +0000
Message-ID: <13809.c195106739@nixpkgs.nixlore.dev>
In-Reply-To: <13809@nixpkgs.nixlore.dev>
References: <13809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13809#issuecomment-195106739
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heh, I might have gotten a bit excited after staying up all night because I couldn't sleep.

Agreed that hashes are the main security protection here, and that upgrading them provides a more tangible security boost (I'm waiting eagerly for #12645). Also agreed that the goal is to prefer, not require HTTPS, and that downloading from ipfs and the like is useful. I do think the improved privacy is nice, and we get a small efficiency boost by not having to follow HTTP -> HTTPS redirects on any site with properly-deployed HTTPS.

Also, in my experience the URLs in-tree aren't just used by the Nix tools but by humans, i.e. I'll often click the URLs when looking for package updates or checking out homepages for a package.

I don't know about how to implement linting this, but I'll put in a PR to add this to the PR review checklist.
