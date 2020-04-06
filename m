From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iproute: include netem tools
Date: Mon, 06 Apr 2020 12:10:44 +0000
Message-ID: <82298.r388186906@nixpkgs.nixlore.dev>
In-Reply-To: <82298@nixpkgs.nixlore.dev>
References: <82298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82298#pullrequestreview-388186906
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've had a look and updated the PR.
I verified with `diffoscope` that this only adds new files (with the exception that `$out` obviously changes) and tested cross-compilation with `pkgsCross.aarch64-multiplatform-musl.iproute`. It should be fine now :)

Reviewed-by: primeos <primeos@users.noreply.github.com>
