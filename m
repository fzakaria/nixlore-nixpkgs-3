From: "jarjee" <jarjee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mongodb: 3.4.10 -> 4.0.12
Date: Thu, 15 Aug 2019 00:25:18 +0000
Message-ID: <40082.c521467627@nixpkgs.nixlore.dev>
In-Reply-To: <40082@nixpkgs.nixlore.dev>
References: <40082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40082#issuecomment-521467627
X-GitHub-Login: jarjee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current state of this PR: I have 4.0, 3.6 and 3.4 building on OSX now :tada:. They don't seem to build in sandbox mode, I'm not sure if this is a problem / how to resolve this.

The other things that I'd like to do:
- [x] Update v4_0 to use 4.0.12
- [x] Clean up the nix functions, since there are variables that I'm pretty sure aren't actually being used in the builds
