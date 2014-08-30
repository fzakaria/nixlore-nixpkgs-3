From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam: Add logFailures option for adding pam_tally to su
Date: Sat, 30 Aug 2014 15:38:31 +0000
Message-ID: <2644.c53961785@nixpkgs.nixlore.dev>
In-Reply-To: <2644@nixpkgs.nixlore.dev>
References: <2644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2644#issuecomment-53961785
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, putting int `/var/log` allows us not to upset people with portable low-level GNU/Linux configuration skills.

@edolstra do you mind merging this as-is?

If you are OK, I guess @lethalman should already merge it…
