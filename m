From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssh: 10.6p2 -> 10.7p2
Date: Mon, 28 Dec 2026 23:59:36 +0000
Message-ID: <608642.c8168475980@nixpkgs.nixlore.dev>
In-Reply-To: <608642@nixpkgs.nixlore.dev>
References: <608642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608642#issuecomment-8168475980
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mostly just meant the latter. Though, if we restructure a package without changing the eval result, we'll frequently backport that too, though, because it makes automated backporting of updates much easier.
