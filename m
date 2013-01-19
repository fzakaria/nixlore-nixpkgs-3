From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tinc: A VPN daemon with full mesh routing.
Date: Sat, 19 Jan 2013 19:47:48 +0000
Message-ID: <269.c12460008@nixpkgs.nixlore.dev>
In-Reply-To: <269@nixpkgs.nixlore.dev>
References: <269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269#issuecomment-12460008
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, building does nothing with meta AFAIK. Perhaps some strict evaluation would at least test the validity of it... I don't know (for example I didn't know that lib is also in stdenv).
