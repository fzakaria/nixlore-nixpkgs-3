From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Move to explicit gtk2 and gtk3 choice
Date: Mon, 12 Sep 2016 00:05:56 +0000
Message-ID: <18498.c246213970@nixpkgs.nixlore.dev>
In-Reply-To: <18498@nixpkgs.nixlore.dev>
References: <18498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18498#issuecomment-246213970
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've cherry-picked your build fixes to master as they are unrelated to this PR.

Let's not keep this patch for long then -- I'm going to merge it in several days if there are no objections against it. tl;dr: the patch removes `gtk`, `gnome` and several other aliases and sets their versions explicitly for all packages (that's a lot of renaming, that's why we want it sooner), as we have for Qt. It doesn't try to build more packages with GTK+3 yet. cc @edolstra
