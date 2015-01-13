From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use a newer transformers/mtl than the one bundled with GHC
Date: Tue, 13 Jan 2015 14:28:56 +0000
Message-ID: <5649.c69751466@nixpkgs.nixlore.dev>
In-Reply-To: <5649@nixpkgs.nixlore.dev>
References: <5649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5649#issuecomment-69751466
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's worth a shot, but my guess is that you'll run into a package like `doctest` that links the `ghc` library. At that point, it's over. You can't override that. :-)

Overrides work quite well in the new code. It's surprising how far you can get! Still, you can get only so far.
