From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] MinGW: Enable C++ threads with mcfgthreads
Date: Fri, 05 Jun 2020 15:10:26 +0000
Message-ID: <73195.c639555319@nixpkgs.nixlore.dev>
In-Reply-To: <73195@nixpkgs.nixlore.dev>
References: <73195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73195#issuecomment-639555319
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 I'm running into lots of issues with this. I'm appreciative of this, however
- it doesn't compile on macOS, and such breaks macOS -> windows cross compilation for at least haskell.nix
- I can't get a linux -> windows rust compiler built with this.

Is there a global switch to turn this off?
