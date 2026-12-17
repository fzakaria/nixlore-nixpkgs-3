From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] meilisearch: 1.58.0 -> 1.60.1
Date: Thu, 17 Dec 2026 22:09:27 +0000
Message-ID: <603923.c7822749280@nixpkgs.nixlore.dev>
In-Reply-To: <603923@nixpkgs.nixlore.dev>
References: <603923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603923#issuecomment-7822749280
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am generally hesitant about backporting meilisearch updates due to database changes, but the dumpless upgrade feature seems to be stable now and I don't see any obvious breaking changes. I think this should be fine to backport, but I'll leave the final decision to the package maintainers.
