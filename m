From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tree-sitter out of date
Date: Sat, 08 Feb 2020 19:58:19 +0000
Message-ID: <75863.c583771210@nixpkgs.nixlore.dev>
In-Reply-To: <75863@nixpkgs.nixlore.dev>
References: <75863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75863#issuecomment-583771210
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Builds just fine on master.

It appears to have race conditions in the test suite, but will eventually build.  Hydra has failed a few times, but is currently succeeding:
https://hydra.nixos.org/build/111630249

For me it just failed on NixOS with sandboxes enabled, then succeeded when I tried to re-run.  Hopefully fixed in the newer version :crossed_fingers:
