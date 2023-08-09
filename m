From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Apache Guacamole
Date: Wed, 09 Aug 2023 08:43:27 +0000
Message-ID: <17879.c1670916729@nixpkgs.nixlore.dev>
In-Reply-To: <17879@nixpkgs.nixlore.dev>
References: <17879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17879#issuecomment-1670916729
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How to use it without proxy? I tried to access it directly by ip address and port - no luck. And I also tried with caddy but no luck also.

In your caddy setup I don't understand this: `reverse_proxy nixos.lan:8080 {`. Don't you have guac running on port 4822. Then why proxy to 8080?
