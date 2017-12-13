From: "zsedem" <zsedem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to create UEFI-only LiveCD?
Date: Wed, 13 Dec 2017 19:46:35 +0000
Message-ID: <32590.c351501344@nixpkgs.nixlore.dev>
In-Reply-To: <32590@nixpkgs.nixlore.dev>
References: <32590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32590#issuecomment-351501344
X-GitHub-Login: zsedem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually you should have multiple boot options in BIOS for the Live CD, one UEFI and one legacy. Are you sure you selected an EFI boot ? Your output does not like it.
