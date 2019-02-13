From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unfree software is unintuitively hidden for new users
Date: Wed, 13 Feb 2019 08:30:40 +0000
Message-ID: <17126.c463105783@nixpkgs.nixlore.dev>
In-Reply-To: <17126@nixpkgs.nixlore.dev>
References: <17126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17126#issuecomment-463105783
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder how acceptable or non-acceptable is having a NixOS option that simultaneously changes `nixpkgs.config` and adds `NIXPKGS_ALLOW_UNFREE=1` in the default environment (obviously, a user's profile can unset the variable). Maybe also set `allowUnfree=false;` in generated profile, so that users can know that the flag exists.
