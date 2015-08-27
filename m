From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdelibs has propagated dependency on cmake, automoc
Date: Thu, 27 Aug 2015 15:47:32 +0000
Message-ID: <9478.c135474010@nixpkgs.nixlore.dev>
In-Reply-To: <9478@nixpkgs.nixlore.dev>
References: <9478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9478#issuecomment-135474010
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's likely that would break compilation of some reverse dependencies. I believe such problems are more about splitting the `$dev` output &ndash; that's what's supposed to "propagate" build-time dependencies (either through *.pc files, this way, or some other way).
