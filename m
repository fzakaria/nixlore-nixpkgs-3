From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update aqbanking
Date: Fri, 18 Oct 2019 15:58:50 +0000
Message-ID: <71304.r303984314@nixpkgs.nixlore.dev>
In-Reply-To: <71304@nixpkgs.nixlore.dev>
References: <71304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71304#pullrequestreview-303984314
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your pull request.

As mentioned, I'm against using third-party mirrors for the sources, except when we can check that its contents are equal to the actual release tarball. Using the Git repository instead of the tarball makes this harder.
