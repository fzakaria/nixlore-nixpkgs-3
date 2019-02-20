From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.mbed-ls: init at 1.6.2
Date: Wed, 20 Feb 2019 12:29:16 +0000
Message-ID: <53956.c465554483@nixpkgs.nixlore.dev>
In-Reply-To: <53956@nixpkgs.nixlore.dev>
References: <53956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53956#issuecomment-465554483
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You might want to report the test failure on aarch64 to upstream.

@rvolosatovs Did you do that? We should probably set `meta.broken = stdenv.isAarch64` and add a comment with a link to the issue.
