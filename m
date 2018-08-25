From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/boot: rename network interfaces already in stage 1
Date: Sat, 25 Aug 2018 09:13:12 +0000
Message-ID: <39329.c415955504@nixpkgs.nixlore.dev>
In-Reply-To: <39329@nixpkgs.nixlore.dev>
References: <39329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39329#issuecomment-415955504
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji any updates on this?

also cc release managers @vcunat @samueldr, since this is the real fix to workarounds for predictable interface naming now not only for networkd but also when using dhcpcd (see #45421)
and cc @fpletz who is working on improving networking in general
