From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvpn: user, forwarding and local state dir
Date: Mon, 05 Aug 2019 02:50:41 +0000
Message-ID: <65878.c518066967@nixpkgs.nixlore.dev>
In-Reply-To: <65878@nixpkgs.nixlore.dev>
References: <65878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65878#issuecomment-518066967
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   can it work without net.ipv4.ip_forward ? or is like for firewalls and default to the secure version.

Sure it works, but without it you can only reach the machine running OpenVPN and nothing on the network behind it so both cases are equally valid.

>   what about ipv6 ?

Yeah, that's missing - nice catch. I have changed the PR but haven't tried it out yet.
