From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim is not compiled with clipboard support
Date: Fri, 23 Jun 2017 06:51:56 +0000
Message-ID: <26726.c310586936@nixpkgs.nixlore.dev>
In-Reply-To: <26726@nixpkgs.nixlore.dev>
References: <26726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26726#issuecomment-310586936
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW `vimHugeX` does have clipboard support compiled in. "Huge" in this case means 25MB and a 161MB closure so you may want to use that.
