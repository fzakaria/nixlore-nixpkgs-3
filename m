From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysrim: init at 0.5.8
Date: Wed, 08 Aug 2018 21:00:09 +0000
Message-ID: <44756.c411550595@nixpkgs.nixlore.dev>
In-Reply-To: <44756@nixpkgs.nixlore.dev>
References: <44756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44756#issuecomment-411550595
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> distutils.errors.DistutilsError: Could not find suitable distribution for Requirement.parse('pytest-runner')

Again, `pytestrunner` is missing. Without sandboxing, it will be downloaded during build.
