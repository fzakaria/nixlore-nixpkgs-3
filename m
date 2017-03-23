From: "rlupton20" <rlupton20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document embedding Emacs configuration inside of an emacsWithPackages
Date: Thu, 23 Mar 2017 22:18:43 +0000
Message-ID: <24243.c288877774@nixpkgs.nixlore.dev>
In-Reply-To: <24243@nixpkgs.nixlore.dev>
References: <24243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24243#issuecomment-288877774
X-GitHub-Login: rlupton20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agree - I have a completely different way to do this, which I'm not sure is particularly nice. I chuck my `.emacs` into `site-start.el`...

Could probably write a nice wrapper for this kind of thing to make it cleaner.
