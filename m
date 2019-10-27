From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add `python3Packages.ckcc-protocol` package, and list it as a dependency for `electrum`.
Date: Sun, 27 Oct 2019 14:07:12 +0000
Message-ID: <66516.c546697938@nixpkgs.nixlore.dev>
In-Reply-To: <66516@nixpkgs.nixlore.dev>
References: <66516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66516#issuecomment-546697938
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like ckcc-protocol requires python 3.6+, please use something like ```disabled = ! isPy3k;``` in the package.
