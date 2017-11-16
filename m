From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] google-cloud-sdk: disable gce as a dependency by default (fixes #31369)
Date: Thu, 16 Nov 2017 14:02:20 +0000
Message-ID: <31709.c344931277@nixpkgs.nixlore.dev>
In-Reply-To: <31709@nixpkgs.nixlore.dev>
References: <31709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31709#issuecomment-344931277
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dropped the overlay and added a top level package with gce-enabled as per @zimbatm suggestion. The last commit adds the `google-cloud-sdk-gce` package to the top-level and Python packages and can be skipped if we don't want to introduce new packages.
