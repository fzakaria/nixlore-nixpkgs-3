From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dejadup init:34.2.
Date: Sat, 20 Aug 2016 13:16:00 +0000
Message-ID: <17844.c241199586@nixpkgs.nixlore.dev>
In-Reply-To: <17844@nixpkgs.nixlore.dev>
References: <17844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17844#issuecomment-241199586
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disregard everything I've said. It's all mostly sorted out upstream or automated with autotools.

~~I'm not too familiar with either myself. A while back I added the vala support to libsoup so I vicariously picked up a few tidbits of this and that... But I'm really not too sure how it all adds up.~~

~~I'm currently trying to update vala to 32.1 so I'll push ~~a patch~~ the dependency with an optional argument so we'll have something more concrete to mess around with at least.~~

~~(EDIT) I found -DSECRET_WITH_UNSTABLE and -DSECRET_COMPILATION in the Makefile.am of libsecret so the reference to unstable APIs might make things tricky... I'll need some time. :/~~

~~(EDIT) it might that you're right and that document is poorly worded and actually refers to libsecret? I'll look in other distro's libsecret to see if that change is ever used with them... Maybe I was just overthinking it all :D~~
