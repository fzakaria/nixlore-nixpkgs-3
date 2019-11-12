From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.geopy: 1.20 -> unstable-2019-11-10
Date: Tue, 12 Nov 2019 17:12:24 +0000
Message-ID: <73158.r315700652@nixpkgs.nixlore.dev>
In-Reply-To: <73158@nixpkgs.nixlore.dev>
References: <73158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73158#pullrequestreview-315700652
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you mind squashing the commits? I would do two, one where you freeze the python2 version, and another where you bump the python3 version, otherwise looks okay...

I would prefer to have some unit tests, generally these don't require network access.
