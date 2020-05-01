From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromecast doesn't work with NixOS firewall enabled
Date: Fri, 01 May 2020 18:21:42 +0000
Message-ID: <49630.c622503318@nixpkgs.nixlore.dev>
In-Reply-To: <49630@nixpkgs.nixlore.dev>
References: <49630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49630#issuecomment-622503318
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, looking for `load-media-router-component-extension`, it seems this is wildly recommended across the internet to fix chromecast streaming support.

I'm not sure why it doesn't default to ON in chromium (I'd expect this to hit other distro users with firewalls enabled by default too?), but I'd be a bit hesitant with deviating from upstreams defaults, without further understanding why.

@primeos, any ideas?
