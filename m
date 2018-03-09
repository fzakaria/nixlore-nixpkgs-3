From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: Mark as broken on non-86_64 platforms
Date: Fri, 09 Mar 2018 17:03:09 +0000
Message-ID: <36642.c371874960@nixpkgs.nixlore.dev>
In-Reply-To: <36642@nixpkgs.nixlore.dev>
References: <36642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36642#issuecomment-371874960
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have always thought that `meta.platforms` is the Nixpkgs set of supported platforms for the package. If we don't know how to build it at `aarch64`, then this architecture is not in the `meta.platforms`.
