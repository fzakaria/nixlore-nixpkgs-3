From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: libgcrypt removal
Date: Mon, 21 Dec 2026 21:29:32 +0000
Message-ID: <573961.c7927200758@nixpkgs.nixlore.dev>
In-Reply-To: <573961@nixpkgs.nixlore.dev>
References: <573961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573961#issuecomment-7927200758
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not really sure that wireshark (and tshark?) can remove this dep. It has optional support for gnutls but only as an extra dep, not a replacement (https://www.wireshark.org/docs/wsdg_html_chunked/ChLibsGNUTLS.html). 
I have asked in their official channels and hopefully a dev responds. 
I assume that because this is a analysis tool, it doesn't use this for securing users and there likely isn't a big motive to switch.
