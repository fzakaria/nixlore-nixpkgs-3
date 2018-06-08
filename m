From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma5 quick launch Alt-F2 shortcut stopped working
Date: Fri, 08 Jun 2018 10:20:45 +0000
Message-ID: <41665.c395718588@nixpkgs.nixlore.dev>
In-Reply-To: <41665@nixpkgs.nixlore.dev>
References: <41665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41665#issuecomment-395718588
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, when is it not working? After some time? Before you logout, could you verify that `krunner` is still running?

If you have time and want to test Plasma 5.13, you could use my pr: https://github.com/NixOS/nixpkgs/pull/40893
Maybe your problem is gone with the new Plasma version.
