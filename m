From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme: nginx is required to serve challenge, but does not start without certs
Date: Thu, 19 May 2016 11:12:01 +0000
Message-ID: <12655.c220294815@nixpkgs.nixlore.dev>
In-Reply-To: <12655@nixpkgs.nixlore.dev>
References: <12655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12655#issuecomment-220294815
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think if someone converts it to a systemd oneshot job and makes nginx/apache depend on it, we're likely to merge it.

nixos hydra uses a variation of this: https://github.com/NixOS/nixos-org-configurations/commit/19b956005ab850dcfc0112288e5a0c3f808c05f0#diff-73514aaa2e0242ed442a1a714999fb45R371
