From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add microscheme
Date: Mon, 16 Feb 2015 21:46:45 +0000
Message-ID: <6342.c74577372@nixpkgs.nixlore.dev>
In-Reply-To: <6342@nixpkgs.nixlore.dev>
References: <6342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6342#issuecomment-74577372
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI, now that you are using nix variables with the wrapProgram call, you don't need to put the runtime deps into buildInputs. (The nix variables will be expanded into /nix/store/... paths before being passed to the shell.) It doesn't hurt anyone that they are there, but I just thought you should know.

Ok.
I did not fully understood that and I'm glad you told me.
Thanks!

I will remove them if this is not needed, it's all the less to maintain.

>  We generally try to keep top-level $out pretty "minimal". By that I mean that the $out/examples/ directory better be moved to $out/share/microscheme/examples/ or something like that.

Ok.

I will also adapt accordingly.
Thanks.
