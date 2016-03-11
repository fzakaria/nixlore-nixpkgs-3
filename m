From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme: nginx is required to serve challenge, but does not start without certs
Date: Fri, 11 Mar 2016 22:40:54 +0000
Message-ID: <12655.c195587729@nixpkgs.nixlore.dev>
In-Reply-To: <12655@nixpkgs.nixlore.dev>
References: <12655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12655#issuecomment-195587729
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm now using very ugly hack with activationscripts (which should just be a systemd oneshot), see https://github.com/domenkozar/nixpkgs/commit/4e256ca59966fba8e63e2d6c7d6898a6f2abcd3c
