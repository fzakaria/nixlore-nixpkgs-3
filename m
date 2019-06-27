From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shadowsocks-libev: enable firewall ports
Date: Thu, 27 Jun 2019 20:11:21 +0000
Message-ID: <58649.c506492733@nixpkgs.nixlore.dev>
In-Reply-To: <58649@nixpkgs.nixlore.dev>
References: <58649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58649#issuecomment-506492733
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just as a general policy, poking holes in someones firewal should always be very explicit :) Maybe someone just wants to use a service on localhost or something and doesn't want to deal with the security implications of having it exposed to the wider net.
