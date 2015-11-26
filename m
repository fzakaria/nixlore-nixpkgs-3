From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PAM: reorganize the way pam_ecryptfs and pam_mount get their password
Date: Thu, 26 Nov 2015 00:26:56 +0000
Message-ID: <11195.c159765039@nixpkgs.nixlore.dev>
In-Reply-To: <11195@nixpkgs.nixlore.dev>
References: <11195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11195#issuecomment-159765039
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a doc somewhere explaining how an `rl-unstable.xml` can be added?

I don't see a downside in cherry-picking to 15.09.

Keep in mind I'm possibly the only user of `ecryptfs` on NixOS and @ts468 is likely the only user of `pam_mount`. Even if that's not the case, `cfg.unixAuth = false` is a relatively rare condition.
