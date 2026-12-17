From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spork: init at 1.3.0
Date: Thu, 17 Dec 2026 04:46:14 +0000
Message-ID: <600433.c7795447337@nixpkgs.nixlore.dev>
In-Reply-To: <600433@nixpkgs.nixlore.dev>
References: <600433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600433#issuecomment-7795447337
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems reasonable as a standalone package all things considered. The other referenced PR isn't about to merge tomorrow given it has not been reviewed and there are at least two ways to sort out `spork` being a good fit for both a standalone package and part of any eventual janet packageset.

Using `installShellFiles`'s `installManPage` might be slightly more robust than the `mv` performed here, but the `mv` does the trick.
