From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.openvpn.enable defaults to true
Date: Thu, 10 Sep 2015 08:38:50 +0000
Message-ID: <9764.c139168621@nixpkgs.nixlore.dev>
In-Reply-To: <9764@nixpkgs.nixlore.dev>
References: <9764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9764#issuecomment-139168621
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the `enable` option has no effect. What counts is `servers`, which defaults to `{}`. Without any servers defined, the OpenVPN module won't do anything.
