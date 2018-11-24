From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvisor: init at 2018-11-10
Date: Sat, 24 Nov 2018 18:28:00 +0000
Message-ID: <50218.c441386661@nixpkgs.nixlore.dev>
In-Reply-To: <50218@nixpkgs.nixlore.dev>
References: <50218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50218#issuecomment-441386661
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good to me. 
But, it's really tricky to build a Bazel project in nixpkgs. It would  be nice to have a `bazel2nix` tool! Moreover, I don't know how this build will be robust on Bazel upgrades.

This is not required, but it would be nice to have a NixOS test that uses this container runtime engine. I could help on that.

@GrahamcOfBorg build gvisor
