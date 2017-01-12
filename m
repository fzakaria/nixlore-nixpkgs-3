From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make cross-compiling with the crossSystem argument work (v2)
Date: Thu, 12 Jan 2017 19:52:12 +0000
Message-ID: <21388.c272264483@nixpkgs.nixlore.dev>
In-Reply-To: <21388@nixpkgs.nixlore.dev>
References: <21388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21388#issuecomment-272264483
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I posted this pull request one day before Christmas Eve.  Now that the holidays are over, maybe a nixpkgs member would be interested in looking at it and merging it?  There was a lot of interest on my previous attempt (https://github.com/NixOS/nixpkgs/pull/18386) and I thought people were gung-ho to get it merged in.

A lot of this pull request is just fixing logic errors in the recipes for individual packages that are due to people misunderstanding how `stdenv.cross` works.
