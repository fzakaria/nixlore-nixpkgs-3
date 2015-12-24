From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc-arm-embedded downloads a precompiled binary for linux only
Date: Thu, 24 Dec 2015 23:28:27 +0000
Message-ID: <11875.c167166607@nixpkgs.nixlore.dev>
In-Reply-To: <11875@nixpkgs.nixlore.dev>
References: <11875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11875#issuecomment-167166607
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when i was helping stepcut on irc i got things worked down to just this:
`http://pastebin.com/YmJPSDzc` + `nix-build default.nix -A gccCrossStageStatic`
but that only works on linux based nix, the darwin nix uses an incompatible binutils
