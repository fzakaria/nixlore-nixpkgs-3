From: "juliendehos" <juliendehos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cxxtools: init at 2.2.1
Date: Tue, 16 Aug 2016 19:32:25 +0000
Message-ID: <17777.c240212291@nixpkgs.nixlore.dev>
In-Reply-To: <17777@nixpkgs.nixlore.dev>
References: <17777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17777#issuecomment-240212291
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tntnet framework is a set of 3 libraries: cxxtools (generic C++ library), tntdb (C++ database access library) and tntnet (C++ web application framework). I think these libraries deserve their own packages hence this first PR. Zimreader includes an older version of tntnet/cxxtools and doesn't include tntdb.
