From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl broken on darwin
Date: Thu, 25 Feb 2016 06:31:39 +0000
Message-ID: <13401.c188634451@nixpkgs.nixlore.dev>
In-Reply-To: <13401@nixpkgs.nixlore.dev>
References: <13401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13401#issuecomment-188634451
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyway .. nix-shell -p openssl just finished without any issue and installed openssl-1.0.1-r

That's a different openssl version. The one with problems would be tested by `nix-shell -p openssl_1_0_2`.
