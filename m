From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] w3m patches
Date: Mon, 23 Nov 2015 22:59:37 +0000
Message-ID: <11236.c159094869@nixpkgs.nixlore.dev>
In-Reply-To: <11236@nixpkgs.nixlore.dev>
References: <11236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11236#issuecomment-159094869
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the `newgc.patch`, as we only have a more recent version of boehm-gc, so I don't think we need that patch any more.

**EDIT:** I got that backwards; I meant that we should _always_ apply the patch (which has now been replaced with the one from the Arch package).
