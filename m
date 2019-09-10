From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.networkmanager.appendNameservers doesn't do anything
Date: Tue, 10 Sep 2019 08:01:18 +0000
Message-ID: <65925.c529820797@nixpkgs.nixlore.dev>
In-Reply-To: <65925@nixpkgs.nixlore.dev>
References: <65925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65925#issuecomment-529820797
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tazjin Removing the VPN configuration, rebuilding and switching did not work – `resolvconf -l` still lists only the local DNS server. I should've probably mentioned the VPN connection has `autoStart = false;`, so at least the service itself very likely did not cause this.
