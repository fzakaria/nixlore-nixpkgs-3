From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] samba: 4.3.1 -> 4.3.6 for CVE-2015-7560 CVE-2016-0771
Date: Mon, 14 Mar 2016 15:31:40 +0000
Message-ID: <13919.c196369496@nixpkgs.nixlore.dev>
In-Reply-To: <13919@nixpkgs.nixlore.dev>
References: <13919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13919#issuecomment-196369496
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I ran `nox-review pr 13919` it wanted to build `g-wrap`, which was broken. After fixing it, it wanted to build `stardict` too. Also broken. I can remove those two commits from this PR, but I can't run `nox-review pr 13919` locally without fixing them.
