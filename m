From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.stdenv: remove openssl
Date: Mon, 12 Dec 2016 20:04:35 +0000
Message-ID: <21101.c266537288@nixpkgs.nixlore.dev>
In-Reply-To: <21101@nixpkgs.nixlore.dev>
References: <21101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21101#issuecomment-266537288
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't pull in openssl directly, it's stuff like curl and libarchive.
