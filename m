From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: include curl plugin by default
Date: Sat, 28 Apr 2018 19:22:08 +0000
Message-ID: <39506.c385199870@nixpkgs.nixlore.dev>
In-Reply-To: <39506@nixpkgs.nixlore.dev>
References: <39506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39506#issuecomment-385199870
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I've added the requested changes - curl includes gnutlsSupport in its passthru data, and strongswan matches its --enable-openssl/--enable-gcrypt flags to what curl does.  Look good?
