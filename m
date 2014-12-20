From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Change occurrences of gcc to the more general cc
Date: Sat, 20 Dec 2014 19:04:40 +0000
Message-ID: <5392.c67746045@nixpkgs.nixlore.dev>
In-Reply-To: <5392@nixpkgs.nixlore.dev>
References: <5392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5392#issuecomment-67746045
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin If @edolstra decides he is willing to accept "cc" instead of "gcc", then we will make the change globally, in a programmatic way, independent of the Darwin work.  By not having any renaming in our branch anymore, there would be no conflicts in merging in such a change from upstream.
