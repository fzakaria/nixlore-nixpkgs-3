From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clutter*, cogl: remove unused versions
Date: Sun, 25 Sep 2016 15:35:40 +0000
Message-ID: <18955.c249428370@nixpkgs.nixlore.dev>
In-Reply-To: <18955@nixpkgs.nixlore.dev>
References: <18955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18955#issuecomment-249428370
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the compilation with nox-review. Everything it picks up (including webkitgtk212) compiles fine. 

I'll cherry-pick my changeset on top of latest complete hydra build ([b3d7ea](http://hydra.nixos.org/eval/1294162)), rebuild my desktop and check if it still works. I'm not using all of gnome but to me it looks like the list of gnome packages affected by this change is not that big.
I'll report back after dinner
