From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R/generate-shell: Use R from current tree, fix missing wget dep.
Date: Thu, 23 Feb 2017 18:14:42 +0000
Message-ID: <23104.c282074252@nixpkgs.nixlore.dev>
In-Reply-To: <23104@nixpkgs.nixlore.dev>
References: <23104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23104#issuecomment-282074252
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it's meant to create the shell environment you use when running the package list generation scripts.

But the docs don't mention it (yet), see: https://github.com/NixOS/nixpkgs/pull/23069
