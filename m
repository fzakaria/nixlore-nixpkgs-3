From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cargo: problem with CA certificates
Date: Sat, 18 Jul 2015 10:16:18 +0000
Message-ID: <8872.c122526835@nixpkgs.nixlore.dev>
In-Reply-To: <8872@nixpkgs.nixlore.dev>
References: <8872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8872#issuecomment-122526835
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A "simple" fix would be to rebuild cargo against openssl 1.0.2b or superior.

This might be another work around. We do have that version in nixpkgs, only it isn't the default one yet.
