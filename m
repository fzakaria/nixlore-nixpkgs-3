From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel: 0.22.0 doesn't build in Darwin sandbox
Date: Sun, 31 Mar 2019 01:15:16 +0000
Message-ID: <58558.c478302906@nixpkgs.nixlore.dev>
In-Reply-To: <58558@nixpkgs.nixlore.dev>
References: <58558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58558#issuecomment-478302906
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out that Hydra doesn't run with `sandbox = true` for Darwin. So Ofborg sandbox failures are "expected" sometimes and shouldn't be blockers for merging into master. Closing.
