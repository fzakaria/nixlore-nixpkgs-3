From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow: fix for bazel settings for intel mkl, dnnl
Date: Tue, 22 Oct 2019 21:20:10 +0000
Message-ID: <69454.c545160630@nixpkgs.nixlore.dev>
In-Reply-To: <69454@nixpkgs.nixlore.dev>
References: <69454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69454#issuecomment-545160630
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also a bit surprised tensorflow was taken by surprise on that. Good a fix is in sight.

On the other hand, I also want to note bazel was merged to `master`, not `release-19.09`, and we call the channel `nixos-unstable`, so I'm personally comfortable with breaking some things, if the result is something better - we don't really block people relying on stability.
