From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openpts: fix build
Date: Tue, 23 Aug 2016 01:51:33 +0000
Message-ID: <17917.c241604171@nixpkgs.nixlore.dev>
In-Reply-To: <17917@nixpkgs.nixlore.dev>
References: <17917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17917#issuecomment-241604171
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis failed for darwin -- which was never been built successfully http://hydra.nixos.org/job/nixpkgs/trunk/openpts.x86_64-darwin/all

Rebased changes to limit builds on linux.
