From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken PCRE JIT in PHP SAPI module for Apache
Date: Fri, 10 Nov 2017 20:18:02 +0000
Message-ID: <31499.c343575367@nixpkgs.nixlore.dev>
In-Reply-To: <31499@nixpkgs.nixlore.dev>
References: <31499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31499#issuecomment-343575367
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in https://github.com/NixOS/nixpkgs/issues/31451 building PHP with system `pcre` library would seem to fix this though I don't understand why (or what other implications it might have).
