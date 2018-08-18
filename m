From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lightdm-gtk-greeter: make it overridable by other greeters
Date: Sat, 18 Aug 2018 15:21:48 +0000
Message-ID: <44926.c414065437@nixpkgs.nixlore.dev>
In-Reply-To: <44926@nixpkgs.nixlore.dev>
References: <44926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44926#issuecomment-414065437
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's better! Remaining problem is that unnecessary `/etc/lightdm/lightdm-gtk-greeter.conf` appears even if the other greeter is enabled.
