From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: Un-remove some test data
Date: Sun, 06 Jan 2019 08:00:53 +0000
Message-ID: <53479.r189619534@nixpkgs.nixlore.dev>
In-Reply-To: <53479@nixpkgs.nixlore.dev>
References: <53479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53479#pullrequestreview-189619534
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This needs to be rebased onto staging. Also, build all interpreters twice with the second time using `--check` to see if the build is still reproducible. I would expect so.
