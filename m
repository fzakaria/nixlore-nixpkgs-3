From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/network-interfaces: Add support for multiple ipv4 / ipv6 addresses
Date: Sat, 30 Aug 2014 14:41:36 +0000
Message-ID: <3182.c53960243@nixpkgs.nixlore.dev>
In-Reply-To: <3182@nixpkgs.nixlore.dev>
References: <3182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3182#issuecomment-53960243
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes compatibility please. If somebody needs multiple IPs he will find the
new syntax surely.
Am 30.08.2014 16:14 schrieb "William A. Kennington III" <
notifications@github.com>:

> I could fairly trivially support the old syntax with the exception of the
> subnetMask line which I assume isn't very common anymore. I just wanted to
> force a migration to the new syntax so users were more aware of the changes.
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/3182#issuecomment-53959513.
