From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnulib is broken on darwin
Date: Tue, 31 May 2016 03:32:21 +0000
Message-ID: <15849.c222585188@nixpkgs.nixlore.dev>
In-Reply-To: <15849@nixpkgs.nixlore.dev>
References: <15849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15849#issuecomment-222585188
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have a version of "gnulib" in all-packages.nix. Is there a way to force packages to use our version? I suppose we could just remove "/gnulib" and add a symlink to the all-packages.nix's gnulib. That would at least mean we wouldn't have to ask gnulib users to change anything.
