From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble: use our celt library
Date: Fri, 31 Jul 2015 12:02:47 +0000
Message-ID: <9065.c126669138@nixpkgs.nixlore.dev>
In-Reply-To: <9065@nixpkgs.nixlore.dev>
References: <9065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9065#issuecomment-126669138
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general, in-tree libraries seem like a hack to work around the lack of a good dependency management system, which I think we can provide. They just grow closure sizes, increase build time, decrease resilience against major bugs in dependencies, and don't provide much value as far as I can tell. The main thing I can see in favor of them is that they produce a more predictable (and tested by others) artifact.
