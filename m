From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: Fix build and nondeterminism with rundir and vardir.
Date: Wed, 25 Jun 2014 12:30:43 +0000
Message-ID: <3075.c47094278@nixpkgs.nixlore.dev>
In-Reply-To: <3075@nixpkgs.nixlore.dev>
References: <3075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3075#issuecomment-47094278
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, it's not quite right, I haven't noticed that the current expression hacks these paths in a header file. The pull request https://github.com/NixOS/nixpkgs/pull/3055 may be better, though it doesn't fix the mkdir thing.
