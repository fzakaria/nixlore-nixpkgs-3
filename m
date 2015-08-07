From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freeciv: 2.4.0 -> 2.5.0
Date: Fri, 07 Aug 2015 15:38:25 +0000
Message-ID: <9089.c128739375@nixpkgs.nixlore.dev>
In-Reply-To: <9089@nixpkgs.nixlore.dev>
References: <9089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9089#issuecomment-128739375
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl , Thanks, I tested and it compiles fine, even with `gtk` disabled.
@vcunat , I noticed, and freeciv is able to compile either against gtk2 or gtk3, so this should be fine.

The Qt interface was already there in the version 2.4.0, and I did not tried it at the time.  I do not recall why, except that I packaged the SDL client because I found the interface nicer, and this is also the one used for the online version.
