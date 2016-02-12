From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.firewall: We are not good ICMP citizens by default
Date: Fri, 12 Feb 2016 07:53:55 +0000
Message-ID: <12927.c183220647@nixpkgs.nixlore.dev>
In-Reply-To: <12927@nixpkgs.nixlore.dev>
References: <12927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12927#issuecomment-183220647
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: on all your points and thanks for opening this issue. I have `networking.firewall.allowPing = true` on all of my NixOS machines. This is by no means a security but an obscurity measure.

I'm waiting for some more feedback from the @NixOS/nixpkgs-committers gang before implementing this in a few days.
