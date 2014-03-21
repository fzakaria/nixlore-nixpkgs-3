From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing to build gnutls: bind: Address already in use
Date: Fri, 21 Mar 2014 06:09:41 +0000
Message-ID: <1989.c38251402@nixpkgs.nixlore.dev>
In-Reply-To: <1989@nixpkgs.nixlore.dev>
References: <1989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1989#issuecomment-38251402
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unsure if 44e604a affects this weechat problem, but I thought we take it anyway. It could be also related to the fact our libtasn is currently old, I don't know. Certainly it's suspicious that e.g. Arch links weechat against gnutls32.
