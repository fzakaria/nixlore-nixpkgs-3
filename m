From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.11] libffiReal: 3.8.1 -> 3.8.3
Date: Sat, 19 Dec 2026 19:03:18 +0000
Message-ID: <597871.r6425757012@nixpkgs.nixlore.dev>
In-Reply-To: <597871@nixpkgs.nixlore.dev>
References: <597871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597871#pullrequestreview-6425757012
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

builds fine on all three major platforms, and `.tests` builds fine on x86_64-linux. we've seen no issues with this during the staging-next cycle, so this is almost certainly fine.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
