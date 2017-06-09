From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: patch for XSAs: 206, 211, 212, 213, 214 and 215
Date: Fri, 09 Jun 2017 13:52:02 +0000
Message-ID: <26489.c307394424@nixpkgs.nixlore.dev>
In-Reply-To: <26489@nixpkgs.nixlore.dev>
References: <26489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26489#issuecomment-307394424
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, this doesn't cleanly apply to release-17.03. Can you prepare a PR to do that? it may involve cherry-picking multiple commits from master. We do that like:
```
git cherry-pick -x <commit-hash>
```
(the `-x` is important.)
