From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.measurement: now python3 only
Date: Wed, 08 Jan 2020 05:10:43 +0000
Message-ID: <73122.c571893825@nixpkgs.nixlore.dev>
In-Reply-To: <73122@nixpkgs.nixlore.dev>
References: <73122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73122#issuecomment-571893825
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like @FRidh has handled the major version bump in https://github.com/NixOS/nixpkgs/pull/76059.  However, there are still some things for this PR to do, namely:

1. Switch from pypi to github so that we can run the test cases
2. Drop python2 (running the tests shows that, indeed, this does not work on python2)
3. Update the build dependencies to match upstream's changes in the 3.X version
