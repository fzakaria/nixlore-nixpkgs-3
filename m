From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: compiling with ghcjsHEAD produces huge amount of files.
Date: Mon, 22 May 2017 11:24:09 +0000
Message-ID: <25595.c303072923@nixpkgs.nixlore.dev>
In-Reply-To: <25595@nixpkgs.nixlore.dev>
References: <25595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25595#issuecomment-303072923
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan FWIW all those `-with-packages` folders getting created seems to be due to  https://github.com/NixOS/nixpkgs/commit/4b77d425aa5970f39f0637894075d2df8c1575c8#diff-360bed088faac7580cee137eeffb39e0R202 forcing evaluation of `ghcEnv`
