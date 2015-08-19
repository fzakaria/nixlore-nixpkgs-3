From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS closure size increase
Date: Wed, 19 Aug 2015 12:05:39 +0000
Message-ID: <8990.c132563466@nixpkgs.nixlore.dev>
In-Reply-To: <8990@nixpkgs.nixlore.dev>
References: <8990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8990#issuecomment-132563466
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the staging branch still needs to be merged, but there currently is some breakage there (https://github.com/NixOS/nixpkgs/commit/4a495cfbab2b3ab9ae8219ef1812c766bf27b01e#commitcomment-12780893). Also, the whole thing needs to be rebuilt due to a Glibc security patch.
