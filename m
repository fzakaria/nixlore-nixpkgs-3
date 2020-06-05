From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add enableRemoteAccess option
Date: Fri, 05 Jun 2020 16:03:48 +0000
Message-ID: <79559.c639597287@nixpkgs.nixlore.dev>
In-Reply-To: <79559@nixpkgs.nixlore.dev>
References: <79559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79559#issuecomment-639597287
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd rather we went with a design as described in [RFC 42](https://github.com/NixOS/rfcs/pull/42) for this module. I guess we can keep the existing options and build on top of that. I'll try something and mention it here.
