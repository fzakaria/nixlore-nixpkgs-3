From: "jhillyerd" <jhillyerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg: init xf86-video-vboxvideo at 1.0.0
Date: Wed, 14 Nov 2018 02:32:55 +0000
Message-ID: <50280.c438515374@nixpkgs.nixlore.dev>
In-Reply-To: <50280@nixpkgs.nixlore.dev>
References: <50280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50280#issuecomment-438515374
X-GitHub-Login: jhillyerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried it on Windows 10 amd64 virtualbox host, log: https://gist.github.com/jhillyerd/6ab6d20ea440c4da2865bbb34db24cc8

The driver does load now, but still falls back to modeset for me.  Might be my vbox setup though.
