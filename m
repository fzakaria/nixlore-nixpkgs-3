From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Change occurrences of gcc to the more general cc
Date: Sat, 20 Dec 2014 04:02:20 +0000
Message-ID: <5392.c67724019@nixpkgs.nixlore.dev>
In-Reply-To: <5392@nixpkgs.nixlore.dev>
References: <5392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5392#issuecomment-67724019
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra On our branch we've switched back to just "gcc" as a general name for "either gcc or a compiler with a similar interface to gcc", so that now our change surface is much smaller.  We'll start working on the next patch now.
