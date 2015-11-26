From: "robgssp" <robgssp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xserver service: add xinitrc window manager
Date: Thu, 26 Nov 2015 19:21:37 +0000
Message-ID: <11273.c159980346@nixpkgs.nixlore.dev>
In-Reply-To: <11273@nixpkgs.nixlore.dev>
References: <11273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11273#issuecomment-159980346
X-GitHub-Login: robgssp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correction, if `~/.xsession` exists the system-configured window/session managers are ignored. The behavior's fine, but it should be noted in the manual.
