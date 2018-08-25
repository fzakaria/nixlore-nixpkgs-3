From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Intel Parallel Studio stdenv
Date: Sat, 25 Aug 2018 15:25:12 +0000
Message-ID: <32434.c415976710@nixpkgs.nixlore.dev>
In-Reply-To: <32434@nixpkgs.nixlore.dev>
References: <32434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32434#issuecomment-415976710
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking good. I like the idea of people accepting the licence in their config.

That would work well for our clusters we need users to indicate they accept licences before using some software.

Being able to specify the location also works well in the cases were users can provide their own licenses. It would be nice if everyone could share the same basic install though.

Maybe it would make sense to do the licence location through a second derivation that wraps the binaries of the first with wrappers that set the licence location?
