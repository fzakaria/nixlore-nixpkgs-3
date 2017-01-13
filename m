From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make cross-compiling with the crossSystem argument work (v2)
Date: Fri, 13 Jan 2017 00:52:50 +0000
Message-ID: <21388.c272330670@nixpkgs.nixlore.dev>
In-Reply-To: <21388@nixpkgs.nixlore.dev>
References: <21388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21388#issuecomment-272330670
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Thanks, that would have to be fixed before this PR is merged.  If you're looking for a quick solution, maybe just remove the assertion that is failing.  For the longer term, I'd have to look into populating `libxml2.pythonSupport` with a proper boolean variable that says whether it supports Python or not.
