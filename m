From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Touchpad is affected after suspend
Date: Fri, 17 Feb 2017 08:34:07 +0000
Message-ID: <22894.c280587735@nixpkgs.nixlore.dev>
In-Reply-To: <22894@nixpkgs.nixlore.dev>
References: <22894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22894#issuecomment-280587735
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try setting `services.xserver.libinput.naturalScrolling` to your preference along with enabling libinput.
