From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.rednose: fix build on darwin
Date: Sat, 08 Dec 2018 13:17:24 +0000
Message-ID: <51657.c445458534@nixpkgs.nixlore.dev>
In-Reply-To: <51657@nixpkgs.nixlore.dev>
References: <51657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51657#issuecomment-445458534
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes! btw the tests pass, just get stuck in the tearDown methods, specifically in the `reload(sys)`
