From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtags: link to libclang.dylib at absolute path on darwin
Date: Tue, 02 May 2017 20:40:31 +0000
Message-ID: <25309.c298754465@nixpkgs.nixlore.dev>
In-Reply-To: <25309@nixpkgs.nixlore.dev>
References: <25309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25309#issuecomment-298754465
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previous versions of libclang have an absolute path for the library id, so I don't expect any issues if we rewrite it. I'm testing the clang changes to see if that fixes the problem.
