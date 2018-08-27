From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: abort -> throw where it makes sense
Date: Mon, 27 Aug 2018 09:03:44 +0000
Message-ID: <45637.r149633150@nixpkgs.nixlore.dev>
In-Reply-To: <45637@nixpkgs.nixlore.dev>
References: <45637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45637#pullrequestreview-149633150
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I commented on the first few changes, it looks to me like nearly all of these are programmer errors that should abort the evaluation whenever they happen (not skippable, like with `throw`).
So I’m against this change.
