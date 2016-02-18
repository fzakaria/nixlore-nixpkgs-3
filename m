From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] travis-ci improvements
Date: Thu, 18 Feb 2016 15:54:23 +0000
Message-ID: <13006.c185787169@nixpkgs.nixlore.dev>
In-Reply-To: <13006@nixpkgs.nixlore.dev>
References: <13006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13006#issuecomment-185787169
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the third point. Would it make sense to simply ask contributors to rebase against the tip of the current channel instead of master? Unless of course there is a merge conflict, in which case they should rebase it against master.

Sometimes I run `nox-review pr ...`, but almost always everything needs to be rebuild because the PR is rebased against master.
