From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hardening: Lynis recommendations
Date: Wed, 03 Jul 2019 19:56:20 +0000
Message-ID: <63768.c508234018@nixpkgs.nixlore.dev>
In-Reply-To: <63768@nixpkgs.nixlore.dev>
References: <63768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63768#issuecomment-508234018
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had 2 different security scanners complain about `net.ipv4.tcp_timestamps` on nix boxes. I haven't looked into the implications of changing it yet, though.
