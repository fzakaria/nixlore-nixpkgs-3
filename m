From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.future: 0.15.2 -> 0.16.0
Date: Tue, 30 May 2017 09:28:20 +0000
Message-ID: <26220.c304823980@nixpkgs.nixlore.dev>
In-Reply-To: <26220@nixpkgs.nixlore.dev>
References: <26220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26220#issuecomment-304823980
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you move this expression to pkgs/development/python-modules/future/default.nix.

Will edit this asap. Missed that policy.

> Why?

I felt like `fetchFromGitHub` would fit better, as it is more specific. Please correct me if you think that it is not good practice.
