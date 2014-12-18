From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] attic: fix path to OPENSSL headers.
Date: Thu, 18 Dec 2014 07:34:40 +0000
Message-ID: <5374.c67450541@nixpkgs.nixlore.dev>
In-Reply-To: <5374@nixpkgs.nixlore.dev>
References: <5374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5374#issuecomment-67450541
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I just noticed you pushed another commit to this PR. Cherry picked that one, updated version number in package name too (don't forget!) and pushed to master (4a0aff5f3b9f12d4f21636ce975a98180e41aaef).

Maybe we should use `name = "attic-${version}";` to prevent package name and downloaded version from drifting apart.
