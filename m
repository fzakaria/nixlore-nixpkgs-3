From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: fix glibc build
Date: Tue, 23 Jan 2018 22:09:06 +0000
Message-ID: <34205.c359948139@nixpkgs.nixlore.dev>
In-Reply-To: <34205@nixpkgs.nixlore.dev>
References: <34205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34205#issuecomment-359948139
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There currently are two more approaches to fix `rustc` breakage, discussed in #34189;
* Patching `glibc`
* Adjusting the `rustc` test in question to expect the result happening.
