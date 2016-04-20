From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross-compilation broken since using multiple outputs
Date: Wed, 20 Apr 2016 16:13:15 +0000
Message-ID: <14817.c212495272@nixpkgs.nixlore.dev>
In-Reply-To: <14817@nixpkgs.nixlore.dev>
References: <14817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14817#issuecomment-212495272
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, not a very common example, I think, but certainly a plausible use case.

It might warrant some general thoughts on combining multiple adapters that add attributes. The set of them will likely only grow, so we're bound to hit problems at some point if we don't find a nice general solution.
