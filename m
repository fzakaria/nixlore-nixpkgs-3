From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Upgrade kernel compiler to GCC 7.
Date: Mon, 05 Feb 2018 13:27:03 +0000
Message-ID: <34385.c363084014@nixpkgs.nixlore.dev>
In-Reply-To: <34385@nixpkgs.nixlore.dev>
References: <34385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34385#issuecomment-363084014
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO we should *not* backport this to 17.09. Switching compilers is far outside of the scope of a "stable" branch.
