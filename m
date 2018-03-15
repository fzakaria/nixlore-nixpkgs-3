From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: asciidoc-full depends on Java
Date: Thu, 15 Mar 2018 12:59:39 +0000
Message-ID: <37045.c373367329@nixpkgs.nixlore.dev>
In-Reply-To: <37045@nixpkgs.nixlore.dev>
References: <37045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37045#issuecomment-373367329
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's certainly not a perfect solution, but I can then use an overlay which sets `disableJava = true` for `asciidoc-full`.
Alternatively, we could enable Java for x86 only by default.
