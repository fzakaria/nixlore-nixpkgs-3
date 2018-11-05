From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvtm-unstable: init at 2018-03-31
Date: Mon, 05 Nov 2018 07:24:42 +0000
Message-ID: <49770.c435777510@nixpkgs.nixlore.dev>
In-Reply-To: <49770@nixpkgs.nixlore.dev>
References: <49770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49770#issuecomment-435777510
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Please be more specific about large and noticeable fixes or features that are missing in the latest release despite being committed a long time ago — there are projects with rare releases, but by default we consider tracking releases to be the way to go.

Also, is there an upstream issue about a new release?

2. Is it possible to pick a different commit in master to avoid need for also fetching a fix from an unmerged PR? There is always a risk that this specific commit will end up rebased or something…

3. Is there something heavily broken in the latest release? Adding a fresh-from-VCS version requires some motivation, but your real motivation is probably enough (but should be documented). Removing latest-release version in favour of some fresh commit requires a very strong reason.
