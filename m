From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.dash: init at 1.8.0
Date: Fri, 17 Jan 2020 21:48:43 +0000
Message-ID: <77837.c575808036@nixpkgs.nixlore.dev>
In-Reply-To: <77837@nixpkgs.nixlore.dev>
References: <77837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77837#issuecomment-575808036
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The big push for tests is to ensure that a bunch of packages aren't subtly broken. Since the sources are available through github, it's preferred to use from source rather just have our fingers crossed.

This becomes more important when we have to alter upstream version bounds, having tests ensures that we have valid packages, even if upstream isn't testing against those dependency ranges.
