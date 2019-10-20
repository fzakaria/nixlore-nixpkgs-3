From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: remove deprecated extraSubservices option
Date: Sun, 20 Oct 2019 17:28:05 +0000
Message-ID: <71067.c544273073@nixpkgs.nixlore.dev>
In-Reply-To: <71067@nixpkgs.nixlore.dev>
References: <71067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71067#issuecomment-544273073
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes look good, they seem to really only remove that functionality. One thing I'm wondering: Could removing this option be a problem for people because they defined their own services with it? What should they use instead in that case?
