From: "yash-ahir" <yash-ahir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support network-namespace based wireguard vpn setup [feature request]
Date: Fri, 08 Jan 2021 18:01:01 +0000
Message-ID: <52411.c756910229@nixpkgs.nixlore.dev>
In-Reply-To: <52411@nixpkgs.nixlore.dev>
References: <52411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52411#issuecomment-756910229
X-GitHub-Login: yash-ahir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> "on the server-side"

Alright so, using `networking.wireguard` with `"net.ipv4.ip_forward" = 1;` still doesn't seem to work for me, `ips = [ "0.0.0.0/0" ];` for `wg0`. Can you perhaps share your `configuration.nix`?
