From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: CVE-2019-5435
Date: Sun, 16 Jun 2019 12:19:05 +0000
Message-ID: <63203.c502447170@nixpkgs.nixlore.dev>
In-Reply-To: <63203@nixpkgs.nixlore.dev>
References: <63203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63203#issuecomment-502447170
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `fetchurl` uses a "special" version of curl that transparently uses `stdenv.fetchurlBoot` as `fetchurl` so it should be fine.

Ah, ok. I might be doing something wrong, see: https://gist.github.com/mmahut/5390f0e6ab1528274404b24a0337438c
