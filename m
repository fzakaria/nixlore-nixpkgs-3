From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] discord: Fix updater patch to align with the new updater
Date: Mon, 14 Dec 2026 07:06:52 +0000
Message-ID: <602224.c7690561645@nixpkgs.nixlore.dev>
In-Reply-To: <602224@nixpkgs.nixlore.dev>
References: <602224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602224#issuecomment-7690561645
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream changes in 1.0.171 broke discord (on x86_64-linux reportedly). Bumped in #595084.
