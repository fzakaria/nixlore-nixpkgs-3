From: "dashmoho" <dashmoho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.pelican tests fail
Date: Mon, 11 May 2020 13:08:35 +0000
Message-ID: <83513.c626690919@nixpkgs.nixlore.dev>
In-Reply-To: <83513@nixpkgs.nixlore.dev>
References: <83513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83513#issuecomment-626690919
X-GitHub-Login: dashmoho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've extracted patch from https://github.com/getpelican/pelican/commit/9a0a08f460c784053b113a8de709eb4b1bdb6b80. Now I'm able to build and pass tests without problem. Tested on both master and release-20.03.
