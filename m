From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diskrsync: add ssh to PATH
Date: Wed, 28 Mar 2018 10:41:44 +0000
Message-ID: <37969.c376842182@nixpkgs.nixlore.dev>
In-Reply-To: <37969@nixpkgs.nixlore.dev>
References: <37969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37969#issuecomment-376842182
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would only propagate in the context of a build or in a nix-shell, not if someone installs the package. Therefore a wrapper is the way to go.
