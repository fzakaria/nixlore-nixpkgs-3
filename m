From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb-connector-c: fix socket path
Date: Wed, 09 Oct 2019 10:13:25 +0000
Message-ID: <70010.c539936182@nixpkgs.nixlore.dev>
In-Reply-To: <70010@nixpkgs.nixlore.dev>
References: <70010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70010#issuecomment-539936182
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse That's the thing. No warning, no nothing. At least from what I saw. Just that the path is different in the library.

I tested it with my dovecot and @mmilata seems to have run into it with his sympa PR. I'm sure there are more things out there, but most applications probably connect to MariaDB over TCP, so they won't run into this.
