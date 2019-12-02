From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitea startup is broken
Date: Mon, 02 Dec 2019 19:30:31 +0000
Message-ID: <74849.c560545410@nixpkgs.nixlore.dev>
In-Reply-To: <74849@nixpkgs.nixlore.dev>
References: <74849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74849#issuecomment-560545410
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the blacklist of `@chown` and `@privileged` gets us past the test, I think, but there's still problems with the socket.
