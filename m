From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccache.links: pass through C++ language support
Date: Sat, 19 Dec 2026 13:18:19 +0000
Message-ID: <542972.r6423846620@nixpkgs.nixlore.dev>
In-Reply-To: <542972@nixpkgs.nixlore.dev>
References: <542972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542972#pullrequestreview-6423846620
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested the #542927 reproducer: fails with `'cstdio' file not found` on base (`7bf54c3b97`), builds and runs on this PR.

Thanks!

Reviewed-by: tomfitzhenry <tomfitzhenry@users.noreply.github.com>
