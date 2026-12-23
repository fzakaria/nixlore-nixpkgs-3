From: "stanpapa" <stanpapa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libint: 2.11.2 -> 2.14.1
Date: Wed, 23 Dec 2026 15:00:17 +0000
Message-ID: <537092.c7997320953@nixpkgs.nixlore.dev>
In-Reply-To: <537092@nixpkgs.nixlore.dev>
References: <537092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537092#issuecomment-7997320953
X-GitHub-Login: stanpapa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to revive this PR, because libint 2.14.1 has been released. The PR has been changed accordingly.

This should also alleviate @markuskowa concerns about the build timing out. The generator has been parallelised and is much faster now.
