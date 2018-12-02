From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mumble: Failed to execute lsb_release
Date: Sun, 02 Dec 2018 12:33:31 +0000
Message-ID: <51321.c443504171@nixpkgs.nixlore.dev>
In-Reply-To: <51321@nixpkgs.nixlore.dev>
References: <51321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51321#issuecomment-443504171
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Orthogonal to fixing lsb_release, we could also propose the mumble project to use `/etc/os-release`. It is standardized and easy to parse.
