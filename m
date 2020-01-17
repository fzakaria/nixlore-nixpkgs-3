From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.google_api_core: 0.15.0 -> 1.16.0
Date: Fri, 17 Jan 2020 15:54:05 +0000
Message-ID: <77814.c575682563@nixpkgs.nixlore.dev>
In-Reply-To: <77814@nixpkgs.nixlore.dev>
References: <77814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77814#issuecomment-575682563
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> unfortunately the python google packages are pretty broken (at least on python2) ATM, creating a lot of noise when reviewing

Yeah, the reason I opened these is because I need the `google_cloud_storage` package, which is broken on Python 3.7. My first try was to update its dependencies to the latest versions. That did not help, but I thought, I’d open PRs for the bumps anyway.

#77813 and #77819 are related. Should I maybe put them in this pull request too? That would also cause less rebuilds, right?
