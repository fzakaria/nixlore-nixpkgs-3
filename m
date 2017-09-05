From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.wireguard.interfaces.<name>.peers.*.allowedIPs shouldn't create routes
Date: Tue, 05 Sep 2017 11:42:39 +0000
Message-ID: <29001.c327151038@nixpkgs.nixlore.dev>
In-Reply-To: <29001@nixpkgs.nixlore.dev>
References: <29001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29001#issuecomment-327151038
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requires an option to skip adding routes, if the user wants to use dynamic routing protocols instead.
