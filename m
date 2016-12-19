From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel is not supported on darwin
Date: Mon, 19 Dec 2016 22:42:35 +0000
Message-ID: <20579.c268100319@nixpkgs.nixlore.dev>
In-Reply-To: <20579@nixpkgs.nixlore.dev>
References: <20579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20579#issuecomment-268100319
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's useful to look into the possible getconf dependency, because that definitely isn't declared explicitly. The log on that hydra link says "file not found" but doesn't say what file, so it's almost certainly something like that.

When I get a chance in the next few days, I'll see whether I can reproduce this locally - I admit I'm not actually sure how to make my local test build use a container.

@philandstuff, I don't really have the bandwidth to be the maintainer for this package, so what I'd like to do is share enough knowledge that you're able to continue being the maintainer? Or somebody else, I'm not picky.
