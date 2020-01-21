From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Tue, 21 Jan 2020 10:08:28 +0000
Message-ID: <76653.c576609477@nixpkgs.nixlore.dev>
In-Reply-To: <76653@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#issuecomment-576609477
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think patching agda is a good idea. Will this feature be released in 2.6.1.0?
We could always patch the PATH in the makeWrapper script so that the correct ghc is always found.

If we are to implement this, I would suggest letting agda packages have haskell dependencies so that it is more configurable. I don't believe there is anything special about the ieee package apart from the standard library using it.
