From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: add unprivileged option
Date: Fri, 23 Aug 2019 02:43:17 +0000
Message-ID: <67130.c524150762@nixpkgs.nixlore.dev>
In-Reply-To: <67130@nixpkgs.nixlore.dev>
References: <67130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67130#issuecomment-524150762
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About return code: `machinectl shell` was once introduced and then got reverted (https://github.com/NixOS/nixpkgs/commit/cb49c1432417f9576ed12613f0374b3bc23587c2#diff-de8d44b6decd56e2faadb52ff18e2eba). See https://github.com/NixOS/nixpkgs/issues/21044
