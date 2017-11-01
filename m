From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Streamline DPI settings
Date: Wed, 01 Nov 2017 01:47:37 +0000
Message-ID: <25892.c340955182@nixpkgs.nixlore.dev>
In-Reply-To: <25892@nixpkgs.nixlore.dev>
References: <25892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25892#issuecomment-340955182
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on board with moving the DPI settings out of Fontconfig. I don't know how to feel about removing the other rendering settings. I'm not sure everything that uses Fontconfig uses Xft. I don't know how this will act on Wayland, for example.
