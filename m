From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python: add C++ compiler support for distutils
Date: Sun, 16 Oct 2016 16:18:50 +0000
Message-ID: <19585.r4391647@nixpkgs.nixlore.dev>
In-Reply-To: <19585@nixpkgs.nixlore.dev>
References: <19585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19585#pullrequestreview-4391647
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We should of course try to fix the situation on Darwin, while at the same time stick as much as possible to upstream. 

It's not yet clear to me whether this situation is being dealt with upstream. Furthermore, if we fix an issue, we should fix it for all versions of the interpreter that are affected.
