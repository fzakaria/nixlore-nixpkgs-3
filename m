From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neo4j cannot write to disk
Date: Mon, 30 Apr 2018 00:49:39 +0000
Message-ID: <39690.c385295709@nixpkgs.nixlore.dev>
In-Reply-To: <39690@nixpkgs.nixlore.dev>
References: <39690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39690#issuecomment-385295709
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to start fine in the simple NixOS test I put together (linked below), but connecting isn't working...

Oh, right.  Need to set some environment variables -- or perhaps just su over to run as "neo4j".

https://github.com/dtzWill/nixpkgs/commit/c7f314ff0184bc476940095160511a7a0e499d36#diff-ca609eb02968c93ee4420f2faf1f2e33R16 should give an idea.

Hope this helps but we should probably do something to make this better!
