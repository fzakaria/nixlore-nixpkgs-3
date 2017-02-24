From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove myEnvFun
Date: Fri, 24 Feb 2017 17:52:46 +0000
Message-ID: <18315.c282357710@nixpkgs.nixlore.dev>
In-Reply-To: <18315@nixpkgs.nixlore.dev>
References: <18315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18315#issuecomment-282357710
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, Feb 23, 2017 at 01:20:13AM -0800, teh wrote:
> Those seem like valid use cases to me. @domenkozar is `myEnvFun` a support burden? 

It have a lot of bare understandable hacks inside, so I believe it can
be simplified.

Also I feel it can be extended by executing pre-defined, or customized
shell instead bash.
