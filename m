From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: network-online.target is reached before network is online
Date: Mon, 26 Feb 2018 06:40:50 +0000
Message-ID: <35567.c368404936@nixpkgs.nixlore.dev>
In-Reply-To: <35567@nixpkgs.nixlore.dev>
References: <35567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35567#issuecomment-368404936
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding your config: Note that there is also `networking.defaultGateway6.address` and `networking.defaultGateway6.interface`.
