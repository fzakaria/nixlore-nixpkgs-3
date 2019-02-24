From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing IPv6 privacy extensions for undeclared interfaces
Date: Sun, 24 Feb 2019 17:16:27 +0000
Message-ID: <56306.c466795951@nixpkgs.nixlore.dev>
In-Reply-To: <56306@nixpkgs.nixlore.dev>
References: <56306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56306#issuecomment-466795951
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it's a regression since 18.09: my Hydra builders run on stable (18.09) and they prefer the short IPv6, and my current box is on unstable and prefers the long one.  (Both share DHCP server and don't have explicitly configured interfaces.)
