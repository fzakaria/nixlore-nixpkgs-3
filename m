From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] x265: 2.9 -> 3.0
Date: Fri, 24 May 2019 15:42:14 +0000
Message-ID: <61103.c495682634@nixpkgs.nixlore.dev>
In-Reply-To: <61103@nixpkgs.nixlore.dev>
References: <61103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61103#issuecomment-495682634
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c0bw3b I hope it's ok if I ping you. Since you merged the last x265 update, and recently merged a very similar PR #61683, it would be nice if you can review my PR.

The upgrade to 3.0 and `nasm` are easy to review, I can split the NUMA support in a different PR, if it helps, to at least get the CPU optimization for x265 back
