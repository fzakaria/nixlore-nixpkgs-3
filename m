From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Checked maintainers
Date: Sun, 15 Mar 2020 07:23:17 +0000
Message-ID: <82461.c599177188@nixpkgs.nixlore.dev>
In-Reply-To: <82461@nixpkgs.nixlore.dev>
References: <82461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82461#issuecomment-599177188
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc Looks like ofborg doesn't run/build lib tests (only instantiate them via nixpkgs-tarball), which is needed for this to work now. See https://github.com/NixOS/ofborg/pull/438 which should add this.
