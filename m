From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: add EECDH+AESGCM and EDH+AESGCM SSL ciphers
Date: Wed, 26 Feb 2020 16:13:08 +0000
Message-ID: <80952.c591509165@nixpkgs.nixlore.dev>
In-Reply-To: <80952@nixpkgs.nixlore.dev>
References: <80952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80952#issuecomment-591509165
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right!? I tried to start bisecting the issue too, because I was pretty sure updating my nixpkgs from c3414919a539d06a73c41f90dcf2f346523ae585 to ea79a830dcf9c0059656da7f52835d2663d5c436 caused it, but even after reverting to the old version it wasn't fixed. Reverting a couple more nixpkgs updates I've done didn't seem to help either. Really weird, I feel like there's an impurity lingering somewhere
