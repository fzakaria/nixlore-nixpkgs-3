From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.matomo: port to python
Date: Sun, 01 Dec 2019 18:11:20 +0000
Message-ID: <74756.c560138708@nixpkgs.nixlore.dev>
In-Reply-To: <74756@nixpkgs.nixlore.dev>
References: <74756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74756#issuecomment-560138708
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One possibility would be something like this: https://gist.github.com/mmilata/a83d34417522f61c2dde33778e7a2065 (and add the beta to all-tests.nix: https://github.com/mmilata/nixpkgs/commit/1a9216a0eb91788287c48433d9f65a437c28c709#diff-8e2944fa8b75f34d13428287028e1323)

Not sure if it's better or even different wrt VM reuse. Disadvantage is that I don't know how to run the `matomo-beta` test from command line:D
