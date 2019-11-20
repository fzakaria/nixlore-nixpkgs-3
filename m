From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkit: Don't build elogind on non-Linux.
Date: Wed, 20 Nov 2019 22:39:31 +0000
Message-ID: <73837.c556497718@nixpkgs.nixlore.dev>
In-Reply-To: <73837@nixpkgs.nixlore.dev>
References: <73837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73837#issuecomment-556497718
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, looks like the Darwin still fails to evaluate as much as on #60922 (commit 1ca49b80cb97daa053fb48d6751a5cb591a09f75), so while polkit doesn't build on Darwin more or less than it did there, I have at least restored the same way it depended on systemd on Darwin as before my change.

Good to merge from my side.
