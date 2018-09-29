From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: 0.15.0.1 -> 0.15.2
Date: Sat, 29 Sep 2018 16:26:36 +0000
Message-ID: <47528.c425657441@nixpkgs.nixlore.dev>
In-Reply-To: <47528@nixpkgs.nixlore.dev>
References: <47528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47528#issuecomment-425657441
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that 17.09 is the only release branch that still contains a version of Bitcoin vulnerable to CVE-2018-17144 and this PR fixes this.  See also https://github.com/NixOS/nixpkgs/pull/46891.

@jb55 Let me know if you are willing to review this PR.
