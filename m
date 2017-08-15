From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: avrgcclibc fails to build
Date: Tue, 15 Aug 2017 19:01:22 +0000
Message-ID: <28220.c322557883@nixpkgs.nixlore.dev>
In-Reply-To: <28220@nixpkgs.nixlore.dev>
References: <28220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28220#issuecomment-322557883
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`preconfigure = "unset AS"` should do it. See https://github.com/NixOS/nixpkgs/issues/28106 for why (analogous problem with non-standard linker instead of assembler).
