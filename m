From: "gadtfly" <gadtfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALSA restore udev rule not working
Date: Wed, 14 Jul 2021 21:20:17 +0000
Message-ID: <54387.c880218006@nixpkgs.nixlore.dev>
In-Reply-To: <54387@nixpkgs.nixlore.dev>
References: <54387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54387#issuecomment-880218006
X-GitHub-Login: gadtfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm starting to suspect that the root problem for me is that PulseAudio is *not* hooking itself in to my audio card's volume in the way it may be supposed to (I don't know, I'm not particularly famliar with PulseAudio either).

You're right that does seem to be a different issue.

Thank you for your help!
