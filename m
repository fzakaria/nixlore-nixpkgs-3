From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "mass-replace deprecated usage of find -perm (Fixes #9044)"
Date: Wed, 02 Sep 2015 12:55:15 +0000
Message-ID: <9603.c137064234@nixpkgs.nixlore.dev>
In-Reply-To: <9603@nixpkgs.nixlore.dev>
References: <9603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9603#issuecomment-137064234
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis doesn't work for huge rebuilds, at least this free (as beer, IIRC) version doesn't. Someone with Darwin should actually test the thing works before merging, whether we go for this approach or another.
