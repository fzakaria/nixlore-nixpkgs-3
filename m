From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.timesyncd.servers doesn't do anything
Date: Wed, 07 Feb 2018 01:41:12 +0000
Message-ID: <34671.c363626973@nixpkgs.nixlore.dev>
In-Reply-To: <34671@nixpkgs.nixlore.dev>
References: <34671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34671#issuecomment-363626973
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @edolstra @Mic92 
I think `timesyncd.servers` is the intended option and `ntp` is probably a typo.
It's trivial to fix but it's been there for a while so it could cause to silently ignore someone configuration.
