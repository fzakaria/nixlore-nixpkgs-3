From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundler-env: Gemfile.lock is frozen
Date: Wed, 13 Apr 2016 12:33:22 +0000
Message-ID: <14653.c209408240@nixpkgs.nixlore.dev>
In-Reply-To: <14653@nixpkgs.nixlore.dev>
References: <14653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14653#issuecomment-209408240
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is great. If we don't need to re-write the Gemfile.lock then it would also be possible to source it from the package directly in case it contains path dependencies.
