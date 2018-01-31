From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build failure is not reproducible with sandbox (missing latex package)
Date: Wed, 31 Jan 2018 16:07:46 +0000
Message-ID: <34387.c361980802@nixpkgs.nixlore.dev>
In-Reply-To: <34387@nixpkgs.nixlore.dev>
References: <34387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34387#issuecomment-361980802
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>The change in behavior on hydra vs elsewhere is curious!

_Hopefully_ this is just a really unexpected change on master between PR
and merge…

>Do either of you have a log for the successful build? Would be interesting to see where it finds xcolor.

I do have the log. Of course it never mentions xcolor, and doesn't go in
too much details about latex…
