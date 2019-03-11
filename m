From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: attr-2.4.48 causes various breakage due to deprecrated attr/xattr.h
Date: Mon, 11 Mar 2019 15:45:49 +0000
Message-ID: <53716.c471596773@nixpkgs.nixlore.dev>
In-Reply-To: <53716@nixpkgs.nixlore.dev>
References: <53716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53716#issuecomment-471596773
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've send patches for haskellPackages.xattr (already accepted) and areca to upstream. I wanted to do the same for mhddfs but I coun't find a ways to propose the fix. All other packages already have a patch upstream.
