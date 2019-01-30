From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] django: [18.09] CVE-2019-3498
Date: Wed, 30 Jan 2019 23:14:59 +0000
Message-ID: <54941.c459148908@nixpkgs.nixlore.dev>
In-Reply-To: <54941@nixpkgs.nixlore.dev>
References: <54941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54941#issuecomment-459148908
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested every dependency except sage (to which this change shouldn't make any difference) using `nix-review`. The reported failures (buildbot buildbot-full buildbot-ui python27Packages.django-sites python36Packages.channels python36Packages.django-sites) are also present in the `release-18.09` branch.
