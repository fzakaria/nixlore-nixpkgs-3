From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PAM: reorganize the way pam_ecryptfs and pam_mount get their password
Date: Sun, 22 Nov 2015 22:09:45 +0000
Message-ID: <11195.c158807764@nixpkgs.nixlore.dev>
In-Reply-To: <11195@nixpkgs.nixlore.dev>
References: <11195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11195#issuecomment-158807764
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obadz My remark was more about, if we know conflicting options which lead to security issues, then we should add an `assertion` option definition to prevent these.
