From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] New darwin stdenv
Date: Wed, 04 Feb 2015 16:30:58 +0000
Message-ID: <6131.c72887025@nixpkgs.nixlore.dev>
In-Reply-To: <6131@nixpkgs.nixlore.dev>
References: <6131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6131#issuecomment-72887025
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same error, I had installed the cli tools using the gui.
Installing them from CLI with the instructions from the wiki made it work.

On Wed, Feb 4, 2015, 5:09 PM Eric Seidel notifications@github.com wrote:

> Do you have the command-line tools installed? We only look for system
> libraries in /usr at the moment. I believe the pure-darwin branch will
> remove this dependence on the CLI tools, but I'm a bit out of the loop
> there.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/6131#issuecomment-72882636.
