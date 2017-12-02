From: "kevin-hanselman" <kevin-hanselman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netdata: ipfs check not working
Date: Sat, 02 Dec 2017 17:29:24 +0000
Message-ID: <32059.c348706681@nixpkgs.nixlore.dev>
In-Reply-To: <32059@nixpkgs.nixlore.dev>
References: <32059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32059#issuecomment-348706681
X-GitHub-Login: kevin-hanselman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started looking into how to fix this, and from I've gathered I thought I could simply add `python` to `buildInputs`. This does not work, however, and I continue to get the error @davidak mentioned just above.

I'm happy to fix this if I can get some clarification on the work that needs to be done.

I have another question: How is the SHA256 hash of the package calculated? I downloaded the netadata 1.7.0 source code using the same URL as NixOS (https://github.com/firehol/netdata/archive/v1.7.0.tar.gz), and the SHA256sums of both the `.tar.gz` and the `.tar` do not match the one provided in the netdata/default.nix file.
