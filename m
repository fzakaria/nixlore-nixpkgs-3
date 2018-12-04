From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix copy x` works, `nix copy x --no-recursive` does not
Date: Tue, 04 Dec 2018 04:25:24 +0000
Message-ID: <51271.c443966678@nixpkgs.nixlore.dev>
In-Reply-To: <51271@nixpkgs.nixlore.dev>
References: <51271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51271#issuecomment-443966678
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need to take time and collect more data, but I'm seeing a few different issues in `nix copy` that only appear with the chromium paths. When I try to repro with other packages/paths, I cannot reproduce (even when I am triggering the same type of scenario, in terms of cached/not-cached, and signed/not-signed).

I understand if it's closed in the meantime.
