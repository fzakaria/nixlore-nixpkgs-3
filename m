From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement NixOS container networking with networkd
Date: Tue, 31 Dec 2024 18:34:55 +0000
Message-ID: <69414.c2566650435@nixpkgs.nixlore.dev>
In-Reply-To: <69414@nixpkgs.nixlore.dev>
References: <69414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69414#issuecomment-2566650435
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Namely, the ipv6 stack got router advertisement and NAT support, and I don't think radvd is necessary any more

Fwiw in my current infra my nspawn stuff (both ends networkd) do use networkd only for router advertisements, so I'm pretty sure this is obsolete.
