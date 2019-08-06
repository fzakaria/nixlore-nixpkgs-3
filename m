From: "Ptival" <Ptival@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coq_8_10 broken on darwin
Date: Tue, 06 Aug 2019 22:06:05 +0000
Message-ID: <66217.c518861866@nixpkgs.nixlore.dev>
In-Reply-To: <66217@nixpkgs.nixlore.dev>
References: <66217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66217#issuecomment-518861866
X-GitHub-Login: Ptival
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Conditionally adding `darwin.apple_sdk.frameworks.Cocoa` makes it give another error message, this time a linker error seemingly about GTK3 symbols.

I am now trying to build it with `gtk3` added as a build input, but I wonder if CoqIDE even builds on non-darwin architectures...
