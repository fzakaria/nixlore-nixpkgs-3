From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc-wrapper doesn't handle arguments specified in response files
Date: Mon, 19 Dec 2016 14:02:17 +0000
Message-ID: <11762.c267970955@nixpkgs.nixlore.dev>
In-Reply-To: <11762@nixpkgs.nixlore.dev>
References: <11762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11762#issuecomment-267970955
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose we can close this issue? The ghc binaries on `master` seem to work fine now even when use of response files is enabled!

@corngood, @vcunat, do you happen to know whether all relevant fixes for gcc-wrapper have been ported to the `release-16.09` branch?
