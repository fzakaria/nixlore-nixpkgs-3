From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiobookshelf: 2.39.0 -> 3.0.0
Date: Mon, 21 Dec 2026 16:19:57 +0000
Message-ID: <605242.c7918807395@nixpkgs.nixlore.dev>
In-Reply-To: <605242@nixpkgs.nixlore.dev>
References: <605242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605242#issuecomment-7918807395
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unsure if we should backport the change.

I tend to favor backporting here. This is an edge package where upstream probably really only supports a single release. A few of the fixes really read as security related, but are not flagged as such. We can wait for a couple potential fix releases though if we want to give it some time first.
