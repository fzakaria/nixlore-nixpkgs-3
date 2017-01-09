From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrectsel: init at 0.3.2
Date: Mon, 09 Jan 2017 05:06:28 +0000
Message-ID: <21153.r15646855@nixpkgs.nixlore.dev>
In-Reply-To: <21153@nixpkgs.nixlore.dev>
References: <21153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21153#pullrequestreview-15646855
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Fixed autoreconfHook usage and removed explicit dependency on automake as it's already pulled in by autoreconfHook.

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
