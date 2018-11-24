From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd timeout arguments to use infinity instead of 0
Date: Sat, 24 Nov 2018 23:40:56 +0000
Message-ID: <50934.c441403945@nixpkgs.nixlore.dev>
In-Reply-To: <50934@nixpkgs.nixlore.dev>
References: <50934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50934#issuecomment-441403945
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is good as-is targeting the `master` branch since your PR does not change any packages.

A "mass-rebuild" is when hundreds of packages need to be rebuilt after a shared component is changed.
See #50978 for an example and notice the deep red labels. :)
