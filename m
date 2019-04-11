From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tahoe-lafs: clean up inputs
Date: Thu, 11 Apr 2019 19:18:51 +0000
Message-ID: <59231.c482269992@nixpkgs.nixlore.dev>
In-Reply-To: <59231@nixpkgs.nixlore.dev>
References: <59231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59231#issuecomment-482269992
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should keep `numpy` in `propagatedBuildInputs`? Seems to be an optional requirement: https://github.com/tahoe-lafs/tahoe-lafs/search?q=numpy&unscoped_q=numpy
