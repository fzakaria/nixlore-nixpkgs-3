From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Change occurrences of gcc to the more general cc
Date: Sun, 28 Dec 2014 10:04:31 +0000
Message-ID: <5392.c68203048@nixpkgs.nixlore.dev>
In-Reply-To: <5392@nixpkgs.nixlore.dev>
References: <5392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5392#issuecomment-68203048
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti: most of this is due to pypy on i686, which seems just to fail randomly (I experienced that before these cc changes on staging, too).
