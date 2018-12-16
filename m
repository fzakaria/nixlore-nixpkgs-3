From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard: unable to route all traffic through interface
Date: Sun, 16 Dec 2018 23:40:35 +0000
Message-ID: <51258.c447687367@nixpkgs.nixlore.dev>
In-Reply-To: <51258@nixpkgs.nixlore.dev>
References: <51258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51258#issuecomment-447687367
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

likewise. I can ping the interface with allowedIPs of `10.100.0.1` exactly, but with a catchall rule of `0.0.0.0/0`, I can't even ping the interface anymore
