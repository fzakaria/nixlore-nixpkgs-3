From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-watcher: 0.5.0 -> 0.9.0
Date: Wed, 16 Jan 2019 23:24:50 +0000
Message-ID: <51723.c454982858@nixpkgs.nixlore.dev>
In-Reply-To: <51723@nixpkgs.nixlore.dev>
References: <51723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51723#issuecomment-454982858
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The whole derivation isn't fixed output, but the dependencies Bazel will download are. Unfortunately some of the dependencies it downloads also end up building native code.
