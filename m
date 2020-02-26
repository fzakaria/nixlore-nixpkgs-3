From: "sjfloat" <sjfloat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cadence doesn't see jack
Date: Wed, 26 Feb 2020 19:20:17 +0000
Message-ID: <55574.c591597369@nixpkgs.nixlore.dev>
In-Reply-To: <55574@nixpkgs.nixlore.dev>
References: <55574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55574#issuecomment-591597369
X-GitHub-Login: sjfloat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that, having tested your change (thanks very much!), it gets past the error dialog, but still has issues communicating with jack. However, this is only one of several jack clients in nixpkgs that exhibit the same issue. IOW, I believe this is a larger problem that just this instance.

In general, I'm finding that some jack client pkgs work with the jack service and many others do not.

Stated another way, jack functionality in NixOS seem largely (though not totally) to be broken in general.
