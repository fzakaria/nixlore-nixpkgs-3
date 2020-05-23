From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.interfaces.<name?>.proxyARP doesn't enable IPv4 forwarding
Date: Sat, 23 May 2020 14:55:34 +0000
Message-ID: <62339.c633070137@nixpkgs.nixlore.dev>
In-Reply-To: <62339@nixpkgs.nixlore.dev>
References: <62339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62339#issuecomment-633070137
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume `net.ipv4.conf.all_forwarding` was a typo, and should have been renamed to `net.ipv4.conf.all.forwarding` in b250ac929075d4ea2b186046bf28e5519ca9faae.
