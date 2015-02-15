From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add microscheme
Date: Sun, 15 Feb 2015 14:29:25 +0000
Message-ID: <6342.c74419459@nixpkgs.nixlore.dev>
In-Reply-To: <6342@nixpkgs.nixlore.dev>
References: <6342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6342#issuecomment-74419459
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Homepage is http://microscheme.org/, not the gihub page.
> 
> I'm sorry, I preferred the direct access to github rather than a page referencing
> github as first page and the old one as second. I'll fix.

The way I read it, the current homepage is only temporarily stripped down, because it will get rewritten. Or did I misunderstand? (microscheme.org isn't going away, is it?) The homepage points to the canonical github repo, and the github repo points to microscheme.org. This way I know that the nix package expression you're adding is the official repo, and not some arbitrary fork.

I think they document that you have to install avr-gcc and avrdude because they assume that the user is building from the git repo. This PR is about adding microscheme as a _package_, and as such, it should automatically pull in everything needed for it be useable out of the box. If not, humans have to do the work the package system.
