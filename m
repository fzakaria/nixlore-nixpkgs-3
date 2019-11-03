From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add fqdn to /etc/hosts
Date: Sun, 03 Nov 2019 11:32:26 +0000
Message-ID: <72077.c549127625@nixpkgs.nixlore.dev>
In-Reply-To: <72077@nixpkgs.nixlore.dev>
References: <72077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72077#issuecomment-549127625
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `networking.hostName` could disallow the fqdn notation it would also allow to finally get rid of the confusion. A long long time ago, it made sense to map 1 host to 1 fqdn, but these days are long gone.
