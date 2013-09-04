From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice: split help/translation files into separate derivation
Date: Wed, 04 Sep 2013 18:05:13 +0000
Message-ID: <899.c23810720@nixpkgs.nixlore.dev>
In-Reply-To: <899@nixpkgs.nixlore.dev>
References: <899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/899#issuecomment-23810720
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bluescreen303: you can't do separate builds with multiple-output derivations... it's all or nothing. Unfortunately, the only advantage of multiple-outputs is that you can GC some parts afterwards, or when using substitutes.
