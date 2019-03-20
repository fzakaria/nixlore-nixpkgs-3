From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudatoolkit not able to build on recent versions of release-19.03 and master
Date: Wed, 20 Mar 2019 10:21:02 +0000
Message-ID: <57939.c474770145@nixpkgs.nixlore.dev>
In-Reply-To: <57939@nixpkgs.nixlore.dev>
References: <57939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57939#issuecomment-474770145
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knedlsepp How should we fix this?  Should I send a PR adding `cuda-gdb` as an exception to the postinstallcheck?  Or is there a better way to fix this?

Normally I use NixOS as well, but I'm forced to do this on Ubuntu at work, so I'd like to get this fix into `master` and then backport to 19.03 as well.
