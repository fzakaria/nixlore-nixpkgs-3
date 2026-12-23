From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdupes: set MANPATH for "help" command
Date: Wed, 23 Dec 2026 12:58:15 +0000
Message-ID: <606182.r6479684241@nixpkgs.nixlore.dev>
In-Reply-To: <606182@nixpkgs.nixlore.dev>
References: <606182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606182#pullrequestreview-6479684241
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

I was able to reproduce the issue on master by running `fdupes --delete .`.
I also confirmed that your patch fixes the issue.

Reviewed-by: ameertaweel <ameertaweel@users.noreply.github.com>
