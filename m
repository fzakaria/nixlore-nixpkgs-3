From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/system-environment: fix variable substitution
Date: Sat, 05 Oct 2019 14:50:41 +0000
Message-ID: <70137.c538656496@nixpkgs.nixlore.dev>
In-Reply-To: <70137@nixpkgs.nixlore.dev>
References: <70137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70137#issuecomment-538656496
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries, I'm not even sure this means it's a "PAM_ITEM" or if pam_env handles them in addition to "actual" "PAM_ITEM"s or if we care if it's a "PAM_ITEM" or not :grin:.  I saw you mention checking `pam_get_id` which of course doesn't mention HOME, so dunno.  I'm pretty sure I only know about this because I borked it myself before haha.
