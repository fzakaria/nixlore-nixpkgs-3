From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apr: 1.6.5 -> 1.7.0
Date: Tue, 07 May 2019 10:25:23 +0000
Message-ID: <59440.c490024751@nixpkgs.nixlore.dev>
In-Reply-To: <59440@nixpkgs.nixlore.dev>
References: <59440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59440#issuecomment-490024751
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the failure on Darwin is merely a timeout during `clang-7.1.0` rebuild.
Maybe one @NixOS/darwin-maintainers can ~test~ build it locally?
