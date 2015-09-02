From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: align pkgname with attrname
Date: Wed, 02 Sep 2015 13:15:22 +0000
Message-ID: <9602.c137073473@nixpkgs.nixlore.dev>
In-Reply-To: <9602@nixpkgs.nixlore.dev>
References: <9602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9602#issuecomment-137073473
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC the conflicts steer you in the way of setting priorities, but you probably never want to do that with variants like "-full" and rather you want to replace one with the other. Maybe I'm trying to over-engineer this.

Anyway, with the current infrastructure, the state after this PR seems preferable to the state before this PR.
