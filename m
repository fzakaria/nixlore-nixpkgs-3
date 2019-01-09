From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio-osmosdr: 0.1.4 -> 4d83c60, Added support for Soapysdr
Date: Wed, 09 Jan 2019 16:08:52 +0000
Message-ID: <53646.c452752555@nixpkgs.nixlore.dev>
In-Reply-To: <53646@nixpkgs.nixlore.dev>
References: <53646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53646#issuecomment-452752555
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bjornfor debian uses ~90 patches to compensate for the old version

Wow.

> I understand the argument that we do not want to switch to unstable. Should we keep this PR open as "waiting-for-upstream" and hope that there will be a release soon or is there maybe some other middle ground solution?

I don't know what middle ground would be. I see these options:

0. Kindly ask upstream again to make a release. Offer help.
1. Do a local distro-specific fork of the latest release (apparently how debian does it for this package).
2. Do a real fork the project, since upstreams that don't produce releases are effectively dead (IMHO).
3. Switch to unstable and update to arbitrary commits.

Since I'm not an active maintainer (just a guy that played with SDR some time ago) I'm not going to say hard no to option 3. (But you know I prefer option 0.)
