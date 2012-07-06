From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New version of Xpra from the fork
Date: Fri, 06 Jul 2012 01:43:52 +0000
Message-ID: <5.c6795405@nixpkgs.nixlore.dev>
In-Reply-To: <5@nixpkgs.nixlore.dev>
References: <5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5#issuecomment-6795405
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, rebased the branch and added a fix to avoid that unnecessary paths (like those of cython) get added to PYTHONPATH.
