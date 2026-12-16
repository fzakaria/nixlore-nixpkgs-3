From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: git.tests with `withBreakingChanges = true` and incoming default hash change
Date: Wed, 16 Dec 2026 13:03:20 +0000
Message-ID: <589545.c7771563660@nixpkgs.nixlore.dev>
In-Reply-To: <589545@nixpkgs.nixlore.dev>
References: <589545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/589545#issuecomment-7771563660
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit that fixes this is now in upstream as 02a08d785a (setup: fix hash algorithm detection, 2026-11-24), and included from v2.98.0-rc1.
