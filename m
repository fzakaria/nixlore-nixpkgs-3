From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/network-interfaces: Add support for multiple ipv4 / ipv6 addresses
Date: Sat, 30 Aug 2014 10:22:32 +0000
Message-ID: <3182.c53954646@nixpkgs.nixlore.dev>
In-Reply-To: <3182@nixpkgs.nixlore.dev>
References: <3182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3182#issuecomment-53954646
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it necessary to make the old way defunct? Maybe it should complain using trace, but define a single address using the new syntax?
