From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alsa-lib looking for plugin .so in the wong derivation
Date: Mon, 18 May 2015 05:11:22 +0000
Message-ID: <6860.c102924491@nixpkgs.nixlore.dev>
In-Reply-To: <6860@nixpkgs.nixlore.dev>
References: <6860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6860#issuecomment-102924491
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW I just found this topic from 2009 with a relevant discussion: http://permalink.gmane.org/gmane.linux.distributions.nixos/2693.

An aggregate package seems to be a viable solution. The problem with this (which seems to be the one concerning @MarcWeber in the ML) is that adding plugins won’t be possible without rebuilds.
