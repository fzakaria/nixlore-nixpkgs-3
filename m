From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "mass-replace deprecated usage of find -perm (Fixes #9044)"
Date: Wed, 02 Sep 2015 11:58:43 +0000
Message-ID: <9603.c137047191@nixpkgs.nixlore.dev>
In-Reply-To: <9603@nixpkgs.nixlore.dev>
References: <9603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9603#issuecomment-137047191
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rather thought of "reverting only for Darwin", and for simplicity, only in the necessary cases (to minimize file splits). But if "most people" prefer this simple revert, go ahead. (I only fear that noone will really fix this, so we'll stay with broken Cygwin and using deprecated style besides.)
