From: "Akii" <Akii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx serving nix store paths sets last-modified header to unix+1 timestamp
Date: Sun, 29 Jul 2018 13:08:59 +0000
Message-ID: <25485.c408676803@nixpkgs.nixlore.dev>
In-Reply-To: <25485@nixpkgs.nixlore.dev>
References: <25485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25485#issuecomment-408676803
X-GitHub-Login: Akii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's working perfectly for me. I've gzip compression enabled, the etag header is sent and the browser gets a 304 when querying the `If-None-Match` header.
