From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bring back multiple output for binaries
Date: Sat, 30 Mar 2019 10:49:31 +0000
Message-ID: <32082.c478234134@nixpkgs.nixlore.dev>
In-Reply-To: <32082@nixpkgs.nixlore.dev>
References: <32082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32082#issuecomment-478234134
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/58525 has landed and I've backported it to 18.09 and 19.03.

I think enabling this by default is big effort, but it's great that this feature is now available as a better way to `justStaticExecutable`. Maybe that should be now removed or do the bin splitting?
