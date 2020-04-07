From: "jjwatt" <jjwatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3 support for Hy
Date: Tue, 07 Apr 2020 21:35:41 +0000
Message-ID: <84510.c610632770@nixpkgs.nixlore.dev>
In-Reply-To: <84510@nixpkgs.nixlore.dev>
References: <84510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84510#issuecomment-610632770
X-GitHub-Login: jjwatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wow. I feel dumb. I just had a thought that maybe the tests weren't there in the source distribution from PyPI, and so I downloaded the actuall tar.gz and looked inside it. Sure enough, no tests! I'm not sure if in this situation it would be better to build from git instead of PyPI in order to get the tests or if we should prefer the PyPI source.
