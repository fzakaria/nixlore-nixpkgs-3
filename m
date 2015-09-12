From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jitsi: patch RPATHs for missing libraries
Date: Sat, 12 Sep 2015 04:08:07 +0000
Message-ID: <9785.c139711048@nixpkgs.nixlore.dev>
In-Reply-To: <9785@nixpkgs.nixlore.dev>
References: <9785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9785#issuecomment-139711048
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, 11 Sep 2015 00:36:18 -0700
Edward Tjörnhammar notifications@github.com wrote:

> @khumba right now I'm unable to confirm you changes, I'll ping you
> when I do. I have in principal no problem with adding useful
> attributes to the passthru set.

Alright, thanks Edward, no rush.  If I find time this weekend, I'll
test a 32-bit install out and report back whether it works for me,
installing NixOS being the effortless task it is.

> To your last question I would answer, do you need the home of the
> jdk or the jre? It isn't necessarily true that they have to be the
> same, even if they are so at this moment.

Just the JRE, this path is only for runtime; thanks.

Also, I'm interested in maintaining this, so I added a commit for
that.
