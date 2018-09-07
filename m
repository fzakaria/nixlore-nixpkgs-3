From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs module: Fix defaulting of `localSystem` and `system`
Date: Fri, 07 Sep 2018 22:39:18 +0000
Message-ID: <46341.c419584716@nixpkgs.nixlore.dev>
In-Reply-To: <46341@nixpkgs.nixlore.dev>
References: <46341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46341#issuecomment-419584716
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like a confirmation: is this affecting 18.09 too, thus needing a backport? Since #38485 was merged April 19th, and pointed as being at fault, I assume so. I additionally assume so since #46320 was marked as blocking 18.09.

(So yeah, this basically means: please backport or ask appropriately on resolution. :))
