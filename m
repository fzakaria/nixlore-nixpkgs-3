From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add patches for CVE-2020-7039 and CVE-2020-7211
Date: Sat, 01 Feb 2020 23:55:31 +0000
Message-ID: <79050.c581082081@nixpkgs.nixlore.dev>
In-Reply-To: <79050@nixpkgs.nixlore.dev>
References: <79050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79050#issuecomment-581082081
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a manually-merged version of these three commits:
https://gitlab.freedesktop.org/slirp/libslirp/commit/2655fffed7a9e765bcb4701dd876e9dab975f289
https://gitlab.freedesktop.org/slirp/libslirp/commit/82ebe9c370a0e2970fb5695aa19aa5214a6a1c80
https://gitlab.freedesktop.org/slirp/libslirp/commit/ce131029d6d4a405cb7d3ac6716d03e58fb4a5d9

It's not fetchable because it includes an entry to the CHANGELOG which causes it to fail to apply. In the version in this PR, that section is dropped.
