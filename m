From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X11 input broke
Date: Tue, 31 Jan 2017 07:54:42 +0000
Message-ID: <22290.c276297283@nixpkgs.nixlore.dev>
In-Reply-To: <22290@nixpkgs.nixlore.dev>
References: <22290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22290#issuecomment-276297283
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

confirmed, reverting 82bcfef caused this issue to go away.
tested both with `services.xserver.libinput.enable = true` and `false`
