From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "mass-replace deprecated usage of find -perm (Fixes #9044)"
Date: Thu, 03 Sep 2015 11:33:23 +0000
Message-ID: <9603.c137412953@nixpkgs.nixlore.dev>
In-Reply-To: <9603@nixpkgs.nixlore.dev>
References: <9603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9603#issuecomment-137412953
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat ok reverted that commit... is there a way to make nix still use the cache (rather than compile from source) or will that invalidate everything dependent?
