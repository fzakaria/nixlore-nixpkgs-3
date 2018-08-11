From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide: enable working, fix fixable, disable broken tests
Date: Sat, 11 Aug 2018 09:43:56 +0000
Message-ID: <44825.c412264158@nixpkgs.nixlore.dev>
In-Reply-To: <44825@nixpkgs.nixlore.dev>
References: <44825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44825#issuecomment-412264158
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked over this with a fresh head and could find only several minor OCD things.

Old versions are kept as `docheck/continues-in-a-big-way-v2` (the version before today) and `docheck/continues-in-a-big-way-v2-ocd` (the version with ocd spelled out) for diffing. I squashed OCD patches into the current version.

It merges with staging, it evaluates, everything compiles. LGTM. It's perfect. Let's merge.
