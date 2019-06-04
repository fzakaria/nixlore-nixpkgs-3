From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iperf3: symlink manpage to iperf & split man output
Date: Tue, 04 Jun 2019 04:45:17 +0000
Message-ID: <62610.c498519155@nixpkgs.nixlore.dev>
In-Reply-To: <62610@nixpkgs.nixlore.dev>
References: <62610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62610#issuecomment-498519155
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Won't it collide with iperf2 ? like right now it's possible to run `nix run nixpkgs.iperf2 nixpkgs.iperf3`. Is it after your PR ?
