From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia GTX 980 "(EE) No devices detected"
Date: Sun, 29 Dec 2019 04:33:35 +0000
Message-ID: <76569.c569473929@nixpkgs.nixlore.dev>
In-Reply-To: <76569@nixpkgs.nixlore.dev>
References: <76569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76569#issuecomment-569473929
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably just want to use just `[ "nvidia" ]` while configuring the PCI ID in the Xorg configuration or trying Prime Sync.
