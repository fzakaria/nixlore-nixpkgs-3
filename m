From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme: nginx is required to serve challenge, but does not start without certs
Date: Sun, 17 Apr 2016 20:02:45 +0000
Message-ID: <12655.c211102795@nixpkgs.nixlore.dev>
In-Reply-To: <12655@nixpkgs.nixlore.dev>
References: <12655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12655#issuecomment-211102795
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been asked to setup TLS on http://search.nix.gsc.io/. I'd like to, but have been holding out on doing so until this issue is resolved.

@domenkozar your definitely ugly script looks like it should work. I think that would be an improvement over what we have now. What would you think about putting in a PR for review?
