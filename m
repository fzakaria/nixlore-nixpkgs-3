From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add 'newlib' libc as extra libc
Date: Sun, 30 Sep 2018 05:09:21 +0000
Message-ID: <47533.c425695211@nixpkgs.nixlore.dev>
In-Reply-To: <47533@nixpkgs.nixlore.dev>
References: <47533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47533#issuecomment-425695211
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is newlib a 'libc'? I thought it was more of a toolkit / collection of components for constructing your own libc-esque.... especially good for being able to operate in terms of a small set of primitives you implement.

~~Haven't looked at it in a while though, is it an actual target now?  The concern with the above is that if it's too customizable it's insufficient to say you're targetting "newlib" as opposed to "this platform's newlib-based libc-esque".~~

~~It was my impression no one really actually **used** newlib long-term, it was what you used early in your project to get things going before worrying about ALL the things.  An incredibly valuable use but I'm surprised it's used more permanently. Maybe I was talking to the wrong people or am remembering something else...~~

~~I'll look at it more if I get a chance--apologies if I'm spreading misinformation :) corrections welcome...~~

https://en.wikipedia.org/wiki/Newlib#Inclusion -- oh that's right at least cygwin does use it (!) shows what I know.  Glad to be wrong, at least in its general use.  I do think what I said was true of newlib in some circles... :).

-----

But of course if it IS something it makes sense to target you know i'm in favor and would be interested in helping test ;).

EDIT: oops dash line made unimportant text a GIANT header, fixed to be a split as intended ^_^
