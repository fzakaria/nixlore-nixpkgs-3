From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS for Pentesting Overview
Date: Wed, 12 Mar 2025 17:46:52 +0000
Message-ID: <81418.c2718657664@nixpkgs.nixlore.dev>
In-Reply-To: <81418@nixpkgs.nixlore.dev>
References: <81418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81418#issuecomment-2718657664
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just be aware of the impacts by implementing metapackages. If you build a kali category as metapackage, and one or more tools cannot be installed for any reason (i.e., due to some changes in Nix ecosystem), it will interrupt the installation of the entire category. I think there could be also other impacts to be analyzed.
