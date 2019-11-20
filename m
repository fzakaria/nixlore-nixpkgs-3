From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix many gstreamer packages on Darwin
Date: Wed, 20 Nov 2019 23:02:54 +0000
Message-ID: <60922.c556522052@nixpkgs.nixlore.dev>
In-Reply-To: <60922@nixpkgs.nixlore.dev>
References: <60922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60922#issuecomment-556522052
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't currently have my Darwin machine around (but will have soon).

Well looks like I was wrong, support for that Macbook Air ends at OSX 10.10 (thanks planned obsolescence for perfectly fast hardware, Apple! :-1:), and we only support >= 10.12 since https://matthewbauer.us/blog/darwin-stdenv-update.html

> Unless #70690 wants to incorporate my fixes before I get a chance :)

I think this can be closed, becase around https://github.com/NixOS/nixpkgs/pull/70690#issuecomment-553846018 I see my commit from this PR cherry-picked.

It doesn't seem to update all the files I do here, but that's probably OK.
