From: "yash-ahir" <yash-ahir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support network-namespace based wireguard vpn setup [feature request]
Date: Fri, 08 Jan 2021 17:15:18 +0000
Message-ID: <52411.c756888400@nixpkgs.nixlore.dev>
In-Reply-To: <52411@nixpkgs.nixlore.dev>
References: <52411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52411#issuecomment-756888400
X-GitHub-Login: yash-ahir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @tpanum thank you! I had some trouble on the server-side because I forgot to reboot after setting `"net.ipv4.ip_forward" = 1;`

Can you elaborate? Did you set that on the server or the client? And what is the exact option? I've been getting the same problem with not being able to ping any other interfaces when setting `ips = 0.0.0.0/0` on the serverside.
