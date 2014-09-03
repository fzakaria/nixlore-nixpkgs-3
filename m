From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [don't merge] icedtea7: Update from 2.4.7 -> 2.5.2
Date: Wed, 03 Sep 2014 18:35:15 +0000
Message-ID: <3923.c54344496@nixpkgs.nixlore.dev>
In-Reply-To: <3923@nixpkgs.nixlore.dev>
References: <3923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3923#issuecomment-54344496
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure about the status in the current stdenv. Maybe the fixup phase still isn't run correctly per-output. In the upcoming modularized stdenv it is well handled https://github.com/NixOS/nixpkgs/commits/a8fc68a5c024.
