From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/desktop-managers/xterm: Disable by default
Date: Fri, 06 Sep 2019 21:05:09 +0000
Message-ID: <67355.c529014056@nixpkgs.nixlore.dev>
In-Reply-To: <67355@nixpkgs.nixlore.dev>
References: <67355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67355#issuecomment-529014056
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We may want to open an issue (I can do that) but I definitely consider this a blocker for 19.09. :)

I definitely think that falling back to something like an xsession if nothing else is selected is the right behavior for now. Xterm definitely is a poor name for it, but that's about the only thing wrong with it.
