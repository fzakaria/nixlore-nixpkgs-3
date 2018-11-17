From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS services: When to have a package option
Date: Sat, 17 Nov 2018 17:10:03 +0000
Message-ID: <50476.c439631982@nixpkgs.nixlore.dev>
In-Reply-To: <50476@nixpkgs.nixlore.dev>
References: <50476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50476#issuecomment-439631982
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Essentially echoing @7c6f434c with some details:

The overlay system provides a single global overlay. There is no way to say that you want one service to use an overridden version and for another you don't, which is actually something I use currently. 

There are workarounds for that too, but your proposed solution is inferior. 

AFAIK, I need to fork the module in order to modify it to my needs in that case. Having a package option means I need to fork less often, which is what most people probably want. 

P.S. Kind of curious as to what @7c6f434c is using.
