From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: 2.14 -> 2.14.1
Date: Tue, 19 Jul 2016 16:42:39 +0000
Message-ID: <17108.c233693154@nixpkgs.nixlore.dev>
In-Reply-To: <17108@nixpkgs.nixlore.dev>
References: <17108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17108#issuecomment-233693154
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://reviewable.io/lgtm.png Built locally, runs correctly. Merging.

> This release fixes a critical defect to incremental builds that may prevent Gradle from executing tasks when inputs or outputs are out of date. This affects the correctness of builds using Gradle 2.14.

Should we backport? 16.03 is on 2.12.

---

Reviewed 1 of 1 files at r1.
Review status: all files reviewed at latest revision, all discussions resolved, some commit checks broke.

---

_Comments from [Reviewable](https://reviewable.io:443/reviews/nixos/nixpkgs/17108#-:-KN31EZ0Upsmx3URPsZq:-385462646)_
