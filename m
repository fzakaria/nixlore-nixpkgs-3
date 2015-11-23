From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PAM: reorganize the way pam_ecryptfs and pam_mount get their password
Date: Mon, 23 Nov 2015 00:04:18 +0000
Message-ID: <11195.c158820991@nixpkgs.nixlore.dev>
In-Reply-To: <11195@nixpkgs.nixlore.dev>
References: <11195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11195#issuecomment-158820991
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp, after this patch, I know of no such combination.

Prior to the patch, `(ecryptfs || pam_mount) && !unixAuth` could lead to login without credentials.
