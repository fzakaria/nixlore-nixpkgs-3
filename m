From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: add asOf helper
Date: Mon, 23 Jan 2017 16:39:01 +0000
Message-ID: <22058.c274540746@nixpkgs.nixlore.dev>
In-Reply-To: <22058@nixpkgs.nixlore.dev>
References: <22058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22058#issuecomment-274540746
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not just use the `fetchTarball` from nixUnstable and tell users to upgrade if they don't have it? It's not like this is going to be needed for core nixpkgs usage or anything.
