From: "eternaleye" <eternaleye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: Pass --build --host on non-arm
Date: Tue, 22 Aug 2017 14:55:23 +0000
Message-ID: <28374.c324052309@nixpkgs.nixlore.dev>
In-Reply-To: <28374@nixpkgs.nixlore.dev>
References: <28374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28374#issuecomment-324052309
X-GitHub-Login: eternaleye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll note that Exherbo's approach is not "using an unprefixed shim toolchain", but rather using prefixed tools in all cases and shadowing the unprefixed commands with hard-fail commands in the build env. It used to not install them at all, but this was found to be too disruptive at the user level.
