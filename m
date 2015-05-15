From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: undefined reference to `gnutls_protocol_set_priority'
Date: Fri, 15 May 2015 09:12:31 +0000
Message-ID: <7833.c102333040@nixpkgs.nixlore.dev>
In-Reply-To: <7833@nixpkgs.nixlore.dev>
References: <7833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7833#issuecomment-102333040
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably best to just override `gnutls` to `gnutls33` for the failing packages.
