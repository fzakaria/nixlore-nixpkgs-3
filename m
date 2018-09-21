From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mark long-failing packages broken for 18.09 (2)
Date: Fri, 21 Sep 2018 10:01:59 +0000
Message-ID: <47108.c423481494@nixpkgs.nixlore.dev>
In-Reply-To: <47108@nixpkgs.nixlore.dev>
References: <47108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47108#issuecomment-423481494
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`acl2`: I guess no point in waiting for release, and the patch that solves the immediate problem is not applicable directly to 8.0, and it doesn't look like they have many regressions, so a pre-release bump: de764e65f0d655c6cdd9fca23abd101290a2a6b6
