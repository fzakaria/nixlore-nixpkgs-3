From: "cumber" <cumber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boo language fails to build on HEAD
Date: Mon, 09 Jan 2017 05:13:13 +0000
Message-ID: <16528.c271212458@nixpkgs.nixlore.dev>
In-Reply-To: <16528@nixpkgs.nixlore.dev>
References: <16528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16528#issuecomment-271212458
X-GitHub-Login: cumber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, actually banshee depends on `mono` itself (and on a few things that also depend upon `mono`). I have no idea whether or not it's likely to work if banshee is built against one version of mono, and against boo that is built against a different version of mono.

Since I haven't done much more with banshee than start it up, and as I understand it boo is only needed by banshee as a way of writing extensions, I may well not have exercised that part at all.
