From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: asciidoc-full depends on Java
Date: Thu, 15 Mar 2018 09:12:52 +0000
Message-ID: <37045.c373309027@nixpkgs.nixlore.dev>
In-Reply-To: <37045@nixpkgs.nixlore.dev>
References: <37045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37045#issuecomment-373309027
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was just recently changed to `oraclejdk` in https://github.com/NixOS/nixpkgs/pull/35510.
I'm fine with granular options, even though it will be quite some work to make packages not use `asciidoc-full` anymore.
