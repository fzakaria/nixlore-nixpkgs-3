From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update tensorflow (1.15.1) to work with glibc 2.3 and bazel_1
Date: Wed, 26 Feb 2020 11:37:35 +0000
Message-ID: <81035.c591382590@nixpkgs.nixlore.dev>
In-Reply-To: <81035@nixpkgs.nixlore.dev>
References: <81035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81035#issuecomment-591382590
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir I updated build-bazel-package to take a specific version of bazel, defaults to bazel, but will updated to bazel_1 after the other PR is merged, not sure if this is the best way to go...
