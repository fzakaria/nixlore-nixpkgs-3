From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/networking-interfaces: make static routes configurable
Date: Thu, 27 Jul 2017 22:41:46 +0000
Message-ID: <27688.c318506721@nixpkgs.nixlore.dev>
In-Reply-To: <27688@nixpkgs.nixlore.dev>
References: <27688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27688#issuecomment-318506721
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested IPv4/6 addresses/routes. Everything is working except the stop script fails to remove IPv4 routes for some reason.
