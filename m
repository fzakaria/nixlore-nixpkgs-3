From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-msgpack test fails when building on my machine due to encoding
Date: Sun, 11 Nov 2018 21:35:56 +0000
Message-ID: <50231.c437707175@nixpkgs.nixlore.dev>
In-Reply-To: <50231@nixpkgs.nixlore.dev>
References: <50231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50231#issuecomment-437707175
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To test this hypothesis, I'm now recompiling everything up from glibc with the sandbox on, and will report when that's done.

DIdn't work :( still getting the same error.

https://github.com/NixOS/nixpkgs/issues/32656 also suggests the sandbox as the issue, and at some point the problem just went away for them. So odd ...
