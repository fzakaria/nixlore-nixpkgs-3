From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support nested user chrootenv environments
Date: Thu, 30 May 2019 09:46:30 +0000
Message-ID: <61740.c497272264@nixpkgs.nixlore.dev>
In-Reply-To: <61740@nixpkgs.nixlore.dev>
References: <61740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61740#issuecomment-497272264
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil mine is completely unneeded after this, since this PR doesn't do any nftw or ftw calls seemingly, which are buggy in glibc.
