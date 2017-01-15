From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sun, 15 Jan 2017 16:18:31 +0000
Message-ID: <21268.c272705287@nixpkgs.nixlore.dev>
In-Reply-To: <21268@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#issuecomment-272705287
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, now that I think of it, I sort of arbitrarily picked which of `stdenv.cross` vs `crossSystem` would be host vs target. The reality is old code is mostly ad-hoc, but with a smidgen of doing the *other* way than what I picked more often that not. [That would be `host  = stdenv.cross` `target = crossSystem`.]

I'll probably redo with this in a bit.
