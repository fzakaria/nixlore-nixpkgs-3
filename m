From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration not interpreted using perl
Date: Mon, 04 Jan 2021 02:07:41 +0000
Message-ID: <53672.c753720626@nixpkgs.nixlore.dev>
In-Reply-To: <53672@nixpkgs.nixlore.dev>
References: <53672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53672#issuecomment-753720626
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many issues could end up causing similar behaviour. It might not be that the kernel *again* decided to stop interpreting the shebang in its entirety.

I guess you'll need to have a minimal repro, so we can see what's going on. Shouldn't it fail on Hydra too, if it is a reproducible issue? I don't remember if the issue eluded our tests at the time. Though it's likely to be a **new** issue, rather than linked to a now year old issue. Or else we'll have to have strong words with the kernel, again. Though, check with the most up to date kernel, I'm running 5.4 past .77 and I haven't had this issue.
