From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update sha256 for mutt sidebar patch
Date: Tue, 18 Nov 2014 13:51:49 +0000
Message-ID: <5032.c63473281@nixpkgs.nixlore.dev>
In-Reply-To: <5032@nixpkgs.nixlore.dev>
References: <5032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5032#issuecomment-63473281
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the patch is susceptible to change, you can use fetchpatch instead of fetchurl, which normalize the patch so that non-code changes don't change the sha.
