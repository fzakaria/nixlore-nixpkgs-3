From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeronet: init at 0.6.2
Date: Mon, 21 May 2018 20:47:44 +0000
Message-ID: <40883.c390777661@nixpkgs.nixlore.dev>
In-Reply-To: <40883@nixpkgs.nixlore.dev>
References: <40883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40883#issuecomment-390777661
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, maybe we'll get ZeroNet here soon.
You can probably for the most part copy this other [zeronet commit](https://github.com/NixOS/nixpkgs/pull/31910/files) for the module.
`pkgs/applications/networking/p2p` should be fine as it is, `pkgs/servers` is more for inbound network facing packages.
