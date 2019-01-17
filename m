From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] [WIP] Build nixpkgs with gcc 8 by default
Date: Thu, 17 Jan 2019 08:29:37 +0000
Message-ID: <53760.c455084778@nixpkgs.nixlore.dev>
In-Reply-To: <53760@nixpkgs.nixlore.dev>
References: <53760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53760#issuecomment-455084778
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased this branch onto `staging-next` because there are some python packages failing on `staging` that prevent us to check for gcc8 build failures for lots of packages.
