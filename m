From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replacement of openssl with libressl with a overlay results in evaluation failures
Date: Thu, 07 Mar 2019 19:27:22 +0000
Message-ID: <56994.c470660909@nixpkgs.nixlore.dev>
In-Reply-To: <56994@nixpkgs.nixlore.dev>
References: <56994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56994#issuecomment-470660909
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quickly `find`ing through nixpkgs, I see we also have `wolfssl` and `boringssl`. I don't know if those are meant to be global replacements for OpenSSL the same way LibresSSL is, but if so, would we need to special-case both of them too?

Although, since it hasn't come up yet, maybe nobody needs this at the moment and we can wait for a more comprehensive solution.
