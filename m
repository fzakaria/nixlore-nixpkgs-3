From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] emacs-packages: various updates
Date: Thu, 12 May 2016 17:53:18 +0000
Message-ID: <15295.c218834734@nixpkgs.nixlore.dev>
In-Reply-To: <15295@nixpkgs.nixlore.dev>
References: <15295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15295#issuecomment-218834734
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @ttuegel, this set of changes has completely broken Emacs support on the unstable channel for me.

`ensime` won't even evaluate due to `s` missing; `gh` won't evaluate due to `pcache` missing, etc.  I have to uncomment a huge number of packages just to evaluate my environment at all.

What set of Emacs packages should I switch to?  Are we abandoning the old set?
