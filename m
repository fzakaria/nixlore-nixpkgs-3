From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] retroarch: update to 0.9.9.7
Date: Thu, 26 Dec 2013 13:11:48 +0000
Message-ID: <1384.c31220699@nixpkgs.nixlore.dev>
In-Reply-To: <1384@nixpkgs.nixlore.dev>
References: <1384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1384#issuecomment-31220699
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think they won't tag a realese until 1.0, and in fact they removed the 0.9.9 tarball.
Yes, $(out) not expanded(but it did seem work here strangely), I should use preConfigure.
(I do vote for meta after name :-)
