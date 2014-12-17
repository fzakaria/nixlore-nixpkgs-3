From: "aycanirican" <aycanirican@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs24Packages.haskellMode updated to latest git.
Date: Wed, 17 Dec 2014 18:45:01 +0000
Message-ID: <5367.c67370766@nixpkgs.nixlore.dev>
In-Reply-To: <5367@nixpkgs.nixlore.dev>
References: <5367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5367#issuecomment-67370766
X-GitHub-Login: aycanirican
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right Peter. Let me propose a new release from haskell mode
maintainers. Then I'll update it to use fetch url.
On 17 Dec 2014 16:53, "Peter Simons" notifications@github.com wrote:

> The problem with git URLs is that users who are behind a firewall usually
> cannot access them. HTTP access typically works fine, though. As such, I'd
> rather not depend on git to fetch this package.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/5367#issuecomment-67332807.
