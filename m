From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nut: fix build with openssl 1.1
Date: Sun, 06 Oct 2019 17:56:37 +0000
Message-ID: <67906.c538771305@nixpkgs.nixlore.dev>
In-Reply-To: <67906@nixpkgs.nixlore.dev>
References: <67906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67906#issuecomment-538771305
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream `configure.ac` states:
> Check for with-ssl, and --with-nss or --with-openssl
> Only one can be enabled at a time, with a preference for OpenSSL
> if both are available
