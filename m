From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC/RDY] flent: add manpage + init http-getter
Date: Wed, 13 Jun 2018 14:32:49 +0000
Message-ID: <41614.c396959295@nixpkgs.nixlore.dev>
In-Reply-To: <41614@nixpkgs.nixlore.dev>
References: <41614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41614#issuecomment-396959295
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the end I removed the wrapping since it might pull too much otherwise and wouldn't work in python development mode which was my interest.  The PR juste enables the manpage and add http-getter to cover some tests in flent.

So people should keep using it describing the necessary dependencies `nix-shell -p flent iperf http-getter` etc
