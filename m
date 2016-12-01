From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sbcl and picolisp updates and improvements
Date: Thu, 01 Dec 2016 09:08:58 +0000
Message-ID: <20809.c264119122@nixpkgs.nixlore.dev>
In-Reply-To: <20809@nixpkgs.nixlore.dev>
References: <20809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20809#issuecomment-264119122
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>My impression was that this line was added only because nixpkgs evaluation on that target was broken due to missing option attribute.  E.g. see https://github.com/NixOS/nixpkgs/issues/20254 which is similar case.

And `file:///dev/null` wasn't good enough?

>Are you saying that sbcl is intended to work on x86_64-solaris?

Well, SBCL does claim support for Solaris on x86, amd64 and SPARC.
