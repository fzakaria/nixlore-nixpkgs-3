From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] glibc: 2.30 -> 2.31
Date: Fri, 24 Apr 2020 06:17:32 +0000
Message-ID: <79391.c618824990@nixpkgs.nixlore.dev>
In-Reply-To: <79391@nixpkgs.nixlore.dev>
References: <79391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79391#issuecomment-618824990
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually ended up cancelling much more, in total getting rid of >150k jobs... especially all those staging evaluations that had been included in their main branches already.  It's possible there wasn't too much real work saved by that, but it's hard for me to be quickly sure about that and they didn't seem much useful.
