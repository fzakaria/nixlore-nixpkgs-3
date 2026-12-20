From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki{,-bin}: 26.09.4 -> 26.11
Date: Sun, 20 Dec 2026 05:56:05 +0000
Message-ID: <604505.r6428621153@nixpkgs.nixlore.dev>
In-Reply-To: <604505@nixpkgs.nixlore.dev>
References: <604505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604505#pullrequestreview-6428621153
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm fairly confident that github-actions-darwin-build failure is preexisting, the github actions build environment seems to pretty consistently hit it.

Manually testing the output anki binary, it works great for my use, and the diff looks right to me.

Appreciate the update, and agreed that we should backport it, thanks!

Reviewed-by: euank <euank@users.noreply.github.com>
