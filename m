From: "aionescu" <aionescu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netboot: fix build
Date: Fri, 18 Dec 2026 02:56:12 +0000
Message-ID: <603137.c7828577308@nixpkgs.nixlore.dev>
In-Reply-To: <603137@nixpkgs.nixlore.dev>
References: <603137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603137#issuecomment-7828577308
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, it does not help. But it's also pointless code to have around, as we'll never fall back to the default. Are you suggesting we should keep it?

No, I'm fine with removing it. I was mostly just thinking out loud, sorry if that came out too aggressive.

I'm also in favor of implementing a more "proper" fix (since this also likely broke out-of-tree callers), but I think this PR is fine as-is to unbreak the netboot image in the meantime.
