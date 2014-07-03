From: "hellertime" <hellertime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Thrift-0.6.0.1
Date: Thu, 03 Jul 2014 01:03:56 +0000
Message-ID: <3157.c47855933@nixpkgs.nixlore.dev>
In-Reply-To: <3157@nixpkgs.nixlore.dev>
References: <3157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3157#issuecomment-47855933
X-GitHub-Login: hellertime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I'm new to this. What is the process for seeing this merge available to the nix command line tools?

``` sh
nix-env -qaP\* | grep haskellPackages | grep Thrift
```

Running that seems to indicate that the package isn't yet available to use. Is there a fixed release cycle?
