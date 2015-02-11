From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: failing test in coreutils
Date: Wed, 11 Feb 2015 21:07:42 +0000
Message-ID: <6306.c73964955@nixpkgs.nixlore.dev>
In-Reply-To: <6306@nixpkgs.nixlore.dev>
References: <6306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6306#issuecomment-73964955
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm certain I've seen this already, but I can't find what I did about it (probably just disabled checks temporarily). I guess it's a bug in the tests when running on some filesystems, as it was in other cases https://lists.fedoraproject.org/pipermail/scm-commits/Week-of-Mon-20140407/1223907.html.
