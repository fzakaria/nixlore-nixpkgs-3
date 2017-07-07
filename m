From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unzipNLS does not build
Date: Fri, 07 Jul 2017 14:59:35 +0000
Message-ID: <27207.c313706333@nixpkgs.nixlore.dev>
In-Reply-To: <27207@nixpkgs.nixlore.dev>
References: <27207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27207#issuecomment-313706333
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, my patch needs to come second because it does not compute. *edit* hmm that's annoying actually neither order is correct. There's no actual conflict, but invalidated the extra lines of context.

There's flags to patch to plow ahead and ignore that, but I have no idea if we do them / what we think of that. I suppose easiest thing would be shrinking the lines of context in mine, but that is a mass-rebuild.
