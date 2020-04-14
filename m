From: "the-alex" <the-alex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackage.datatable: 0.8.0 -> 0.9.0
Date: Tue, 14 Apr 2020 00:28:47 +0000
Message-ID: <68716.c613161689@nixpkgs.nixlore.dev>
In-Reply-To: <68716@nixpkgs.nixlore.dev>
References: <68716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68716#issuecomment-613161689
X-GitHub-Login: the-alex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@korayal would you make a PR for this? I just managed to get this compiling on macOS Mojave `10.14.6`. If you don't want to, I can throw one up, but I don't want to be redundant. Your fork here was instrumental in getting my patch to work too, so kudos 🎉 

`xgboost` has a single test dependency on `datatables` that causes it to fail on macOS and this has been bugging me for a while.
