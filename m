From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lichii: init at 457
Date: Sat, 19 Dec 2026 09:38:51 +0000
Message-ID: <596440.r6422801417@nixpkgs.nixlore.dev>
In-Reply-To: <596440@nixpkgs.nixlore.dev>
References: <596440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596440#pullrequestreview-6422801417
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've tested in with a Switch 1 game on aarch64-linux and it seems to work (though poorly compared to `eden`). I guess Switch 2 games should then also work so LGTM.

One more thing before merging: you seem to be using an LLM (the PR description formatting is weird), if that is the case then you need to follow automation policy.

Reviewed-by: marcin-serwin <marcin-serwin@users.noreply.github.com>
