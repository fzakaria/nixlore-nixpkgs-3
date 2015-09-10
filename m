From: "tomjridge" <tomjridge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocaml packaging seems broken e.g. ocsigen
Date: Thu, 10 Sep 2015 20:32:30 +0000
Message-ID: <9749.c139370941@nixpkgs.nixlore.dev>
In-Reply-To: <9749@nixpkgs.nixlore.dev>
References: <9749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9749#issuecomment-139370941
X-GitHub-Login: tomjridge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(ashamed) how do I fetch that particular commit to a locally checked-out
nixpkgs git repo?

Thanks

On 10 September 2015 at 18:54, vbgl notifications@github.com wrote:

> About your first issue (ocsigenserver failing): does the native version
> of the server (ocsigenserver.opt) work? is your issue solved by the
> following change: cbd2ae3
> https://github.com/NixOS/nixpkgs/commit/cbd2ae34751361cbae039f6066459493fa3a0885
> ?
> 
> About your second issue (errors when compiling OCaml programs in a
> specific environment): could you be more precise about the code you attempt
> to compile and the compilation commands you use? (i.e., provide a minimal
> example to help understanding and fixing the issue). Thanks.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/9749#issuecomment-139325656.
