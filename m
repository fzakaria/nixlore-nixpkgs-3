From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen flicker on boot with Nvidia proprietary graphics
Date: Fri, 19 Jan 2018 01:16:27 +0000
Message-ID: <30788.c358836162@nixpkgs.nixlore.dev>
In-Reply-To: <30788@nixpkgs.nixlore.dev>
References: <30788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30788#issuecomment-358836162
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the problem was not the version but that I should have put  `services.xserver.videoDrivers=['nvidia' 'intel']`.
Still having problems like only showing the pointer on a black screen on after startup.
