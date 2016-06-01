From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] glibc, gcc: closure-size fixes for ARM targets
Date: Wed, 01 Jun 2016 10:43:09 +0000
Message-ID: <15867.c222956862@nixpkgs.nixlore.dev>
In-Reply-To: <15867@nixpkgs.nixlore.dev>
References: <15867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15867#issuecomment-222956862
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @edolstra for the glibc parts, I suppose.

Generally looks good to me; now test-building which will take some time...

Also what's our policy for dropping old GCC versions?  4.5 has no in-tree users, 4.6 has only one that could be replaced with a patch.
