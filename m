From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive-new: deps for minted
Date: Mon, 19 Oct 2015 15:07:33 +0000
Message-ID: <10478.c149242639@nixpkgs.nixlore.dev>
In-Reply-To: <10478@nixpkgs.nixlore.dev>
References: <10478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10478#issuecomment-149242639
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, the generated data can be overridden, and it's already used for a few packages.

So this file is auto-generated; should we mark it as such (comment at the top?)

> I don't know how to best handle the external stuff. Is it calling the binaries somehow during LaTeX compilation?

No, it does a `which texlive`; so this needs to be patched.
