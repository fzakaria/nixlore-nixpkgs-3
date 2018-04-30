From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: 0.26.1 -> 0.26.2
Date: Mon, 30 Apr 2018 18:22:07 +0000
Message-ID: <39727.c385485261@nixpkgs.nixlore.dev>
In-Reply-To: <39727@nixpkgs.nixlore.dev>
References: <39727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39727#issuecomment-385485261
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji yes, bumping for master is fine :-)

I'd like to see this in `release-18.03` as well (after #39369), due to the following fixes:

 * Break reference loops when indexing, fixes INTERNAL_ERROR in "notmuch show"
 * Don't call get_mset(0,0,X), fixes crash on some gcc8 using distros
