From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slim: can't easily benefit from `services.xserver.startGnuPGAgent`
Date: Fri, 18 Mar 2016 09:57:15 +0000
Message-ID: <8538.c198286805@nixpkgs.nixlore.dev>
In-Reply-To: <8538@nixpkgs.nixlore.dev>
References: <8538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8538#issuecomment-198286805
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our whole gpg-agent strategy in NixOS is obsolete with GnuPG 2.1.x anyway. Users can now start the daemon entirely for themselves without support from the OS. See  c4018c0e65f825584f6154fd91b85d7ad6fe9896 for details.
