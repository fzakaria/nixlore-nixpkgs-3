From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc450: enable to default option disable-initial-exec-tls
Date: Sat, 28 Mar 2020 16:55:19 +0000
Message-ID: <82711.r383329422@nixpkgs.nixlore.dev>
In-Reply-To: <82711@nixpkgs.nixlore.dev>
References: <82711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82711#pullrequestreview-383329422
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't understand what this PR is supposed to do.

This moves the override of `jemalloc` that was passed into mariadb to a global override for every reference of `jemalloc450`. It also doesn't seem to be a no-op for the mariadb package itself.
