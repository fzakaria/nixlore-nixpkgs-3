From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] korrosync: init at 0.4.0
Date: Sat, 26 Dec 2026 23:54:49 +0000
Message-ID: <559612.c8106847738@nixpkgs.nixlore.dev>
In-Reply-To: <559612@nixpkgs.nixlore.dev>
References: <559612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559612#issuecomment-8106847738
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We looked into this, and applied a fix. Essentially, misbehaviour on account of the unit tests running in a sandbox on Darwin.
