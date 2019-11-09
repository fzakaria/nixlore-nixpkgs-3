From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package tests
Date: Sat, 09 Nov 2019 09:29:55 +0000
Message-ID: <27604.c552082551@nixpkgs.nixlore.dev>
In-Reply-To: <27604@nixpkgs.nixlore.dev>
References: <27604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27604#issuecomment-552082551
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The downside of `passthru.tests` is that test failures won't fail the build and tests are not run automatically. Linking nixos tests has also a discoverability problem.
