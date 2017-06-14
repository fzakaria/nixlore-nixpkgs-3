From: "michalpalka" <michalpalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xen_4_8: init at 4.8.1
Date: Wed, 14 Jun 2017 12:21:25 +0000
Message-ID: <26492.c308414241@nixpkgs.nixlore.dev>
In-Reply-To: <26492@nixpkgs.nixlore.dev>
References: <26492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26492#issuecomment-308414241
X-GitHub-Login: michalpalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Eh? Why? Systemd wasn't even referenced, IIRC.

It seems that systemd was propagated from one of the other dependencies, and just picked up by the configure script.
