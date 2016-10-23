From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: samsung cups drivers fail to build due tu cups/gcc package changes (multiple outputs)
Date: Sun, 23 Oct 2016 19:16:18 +0000
Message-ID: <16238.c255608003@nixpkgs.nixlore.dev>
In-Reply-To: <16238@nixpkgs.nixlore.dev>
References: <16238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16238#issuecomment-255608003
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @spinus @nckx @jokogr 

I'm also experiencing this issue; the package is uninstallable in its current state. Are we able to merge what we've got so far (i.e @jokogr's fork), even though scanner support is broken? IMO a partially working package is better than no package.

I'm happy to test @jokogr's fork and submit a PR for it, but I wanted to run it by you first.
