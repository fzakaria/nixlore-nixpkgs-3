From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.1.1 -> 0.2.0
Date: Tue, 20 Mar 2018 17:43:22 +0000
Message-ID: <37352.c374691431@nixpkgs.nixlore.dev>
In-Reply-To: <37352@nixpkgs.nixlore.dev>
References: <37352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37352#issuecomment-374691431
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It means it's a compile-time dependency, mostly important (and easiest to see why it matters) in the context of cross-compiling: here we want a cmake the builder can execute, not some cmake zig will link against.

LGTM, thanks!
