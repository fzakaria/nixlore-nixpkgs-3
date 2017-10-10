From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: L2TP VPN "Cannot create run-dir " / how to restart network-manager with the latest derivations
Date: Tue, 10 Oct 2017 09:31:42 +0000
Message-ID: <30147.c335416337@nixpkgs.nixlore.dev>
In-Reply-To: <30147@nixpkgs.nixlore.dev>
References: <30147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30147#issuecomment-335416337
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should work with `$(out)/etc/dbus-1/system.d`, I think -- where `$(out)` is output path.
