From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken PCRE JIT in PHP SAPI module for Apache
Date: Fri, 10 Nov 2017 19:45:35 +0000
Message-ID: <31499.c343568161@nixpkgs.nixlore.dev>
In-Reply-To: <31499@nixpkgs.nixlore.dev>
References: <31499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31499#issuecomment-343568161
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's theoretically possible they manage to mix up the symbols from the two versions.  (E.g. dynamic lib pulled by some dependency.)
