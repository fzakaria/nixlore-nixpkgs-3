From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] texlive: 2015 -> 2016
Date: Wed, 31 Aug 2016 07:08:00 +0000
Message-ID: <16391.c243677489@nixpkgs.nixlore.dev>
In-Reply-To: <16391@nixpkgs.nixlore.dev>
References: <16391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16391#issuecomment-243677489
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confident I can fix those and get it into 16.09, even a little later during September, as the current texlive state in master isn't ideal at all AFAIK.

@jokogr, the only related help I can think of: it would be very nice to have an automatic test suite &ndash; a collection of derivations that verifies that particular documents compile fine with respective sets of packages. It's nothing urgent, but it would make any texlive changes easier to merge. Some test cases could be extracted from our past issues already.
