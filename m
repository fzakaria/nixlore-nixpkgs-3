From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove myEnvFun
Date: Fri, 24 Feb 2017 17:58:16 +0000
Message-ID: <18315.c282359151@nixpkgs.nixlore.dev>
In-Reply-To: <18315@nixpkgs.nixlore.dev>
References: <18315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18315#issuecomment-282359151
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, Feb 24, 2017 at 09:56:05AM -0800, Frederik Rietdijk wrote:

> I suppose something like `PATH=:$(nix-build -A someDerivation)/bin $SHELL` would typically be enough?
> 

Doesn't cover case for "I want all my language specific dev environments
built at once with all system"
