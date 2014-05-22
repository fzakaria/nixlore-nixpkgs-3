From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix builder dies with SIGSEGV when installing multiple targets
Date: Thu, 22 May 2014 19:07:15 +0000
Message-ID: <2245.c43930978@nixpkgs.nixlore.dev>
In-Reply-To: <2245@nixpkgs.nixlore.dev>
References: <2245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2245#issuecomment-43930978
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can now confirm that this error was due to a bad RAM module in my MacBook Pro.
