From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 81: bind-9.14.9: 1 advisory
Date: Sun, 02 Feb 2020 09:57:46 +0000
Message-ID: <77926.c581119217@nixpkgs.nixlore.dev>
In-Reply-To: <77926@nixpkgs.nixlore.dev>
References: <77926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77926#issuecomment-581119217
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Affects: Builds of dhcpd versions prior to version 4.4.1 when using BIND versions 9.11.2 or later

We have `dhcp-4.4.1` in 19.09, so we shouldn't be affected.
