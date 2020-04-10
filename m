From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not build stack projects that depend on hpack projects
Date: Fri, 10 Apr 2020 01:22:04 +0000
Message-ID: <84820.c611829200@nixpkgs.nixlore.dev>
In-Reply-To: <84820@nixpkgs.nixlore.dev>
References: <84820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84820#issuecomment-611829200
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this seems unfortunate.

I'm somewhat surprised you were able to figure this out.  I don't know what I would have done had I just been presented with the hash for the cabal files differing.  (Although having the problem explained to me, it does make sense what is happening.)

If you (or anyone else) wants to send a PR overriding stack's hpack dependency, I'll merge it in.  I guess we should also make sure that stack in 19.09 and 20.03 are using the correct version of hpack.
