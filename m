From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildbot9 and plugins
Date: Wed, 17 Aug 2016 18:27:37 +0000
Message-ID: <17699.c240503131@nixpkgs.nixlore.dev>
In-Reply-To: <17699@nixpkgs.nixlore.dev>
References: <17699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17699#issuecomment-240503131
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the PR does a change that packages Travis will build all those packages. If the PR affects a lot of packages that means a lot of rebuilds and then Travis typically runs out of space.
