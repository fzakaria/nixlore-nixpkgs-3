From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: Fix build
Date: Wed, 14 Mar 2018 17:03:39 +0000
Message-ID: <36806.c373098788@nixpkgs.nixlore.dev>
In-Reply-To: <36806@nixpkgs.nixlore.dev>
References: <36806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36806#issuecomment-373098788
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau Regarding the tests: `nose-parameterized` was removed from `pythonPackages` because it has been renamed to `parameterized`, see https://pypi.org/project/nose-parameterized/. I already opened an upstream PR (https://github.com/conan-io/conan/pull/2549) which you can use with `fetchpatch`.
