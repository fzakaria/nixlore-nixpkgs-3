From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Hardened compiler flags by default
Date: Thu, 11 Aug 2016 19:19:37 +0000
Message-ID: <12895.c239263236@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895#issuecomment-239263236
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin, that's exactly what I wanted. Thanks!

A related question: is whether an executable has `PIE` enabled (for example) just a matter of NixOS policy? For example, I've noticed that my installation of apache doesn't have it, but running `checksec` on the apache installed on my Gentoo-hardened machine does have it (so I am assuming it is not insane for this package). Once this branch is merged, will such things have to just be considered over time on a package-by-package basis?
