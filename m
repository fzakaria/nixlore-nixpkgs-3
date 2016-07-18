From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] isso: module & init at 0.9.10 WIP
Date: Mon, 18 Jul 2016 19:01:48 +0000
Message-ID: <13587.c233425444@nixpkgs.nixlore.dev>
In-Reply-To: <13587@nixpkgs.nixlore.dev>
References: <13587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13587#issuecomment-233425444
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After a restart are the comments gone, also every second restart fails.

The example page doesn’t specify an encoding, as you can see in the code

> please change that in the example of the module:
> Example: { general = { log-file = "/var/lib/isso/isso.log"; } ; server = { listen = "localhost:8080"; } ; }

Hm, interesting. I used `http://` in the test as well. But it shouldn’t be necessary imo.
