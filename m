From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binutils is huge
Date: Sat, 01 Sep 2018 19:57:36 +0000
Message-ID: <44936.c417883575@nixpkgs.nixlore.dev>
In-Reply-To: <44936@nixpkgs.nixlore.dev>
References: <44936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44936#issuecomment-417883575
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Sorry, that is my mistake. I didn't binutils to install any libraries when I made the separate libopcodes derivation. But that's what `--disable-install-libbfd` is should do. I have no idea why I also switched to static linking.
