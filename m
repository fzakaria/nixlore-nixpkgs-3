From: "nrbray" <nrbray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Structured patches
Date: Tue, 06 Dec 2022 20:25:46 +0000
Message-ID: <39392.c1339965589@nixpkgs.nixlore.dev>
In-Reply-To: <39392@nixpkgs.nixlore.dev>
References: <39392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39392#issuecomment-1339965589
X-GitHub-Login: nrbray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Anton-Latukha](https://www.reddit.com/user/Anton-Latukha/)

[From...](https://www.reddit.com/r/NixOS/comments/onj3yn/comment/h5vm5fh/)

Quote:

The ability of NixOS/Nix/Nixpkgs to be the best security distribution around depends on the existence of the structured patches.

Since CVEs are always fixed first in the form of a patch application, before upstream fixes it & makes a release with the fix.

If there is no automation to apply a patch, no way to in the standard way to supply all required information to demark it what it is for, no way to scan for what patches are to be applied & what CVE patches are no longer needed, since package got a release.

That is possible only with a structured patches approach.

https://github.com/NixOS/nixpkgs/issues/39392

IDK of recent processes in Nixpkgs, but if structured patches got implemented & are enforced - that would transform the situation, Nixpkgs would become one of the most secure distribution software stores by design.
