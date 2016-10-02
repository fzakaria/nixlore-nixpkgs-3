From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: getaddrinfo only returns ipv4 address for localhost even if ipv6 is enabled
Date: Sun, 02 Oct 2016 09:12:35 +0000
Message-ID: <19148.c250961753@nixpkgs.nixlore.dev>
In-Reply-To: <19148@nixpkgs.nixlore.dev>
References: <19148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19148#issuecomment-250961753
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW neither adding `/etc/gai.conf` from Arch or stopping `nscd` (a shot in the dark) fixed this.
