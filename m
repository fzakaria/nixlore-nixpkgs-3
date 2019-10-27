From: "t184256" <t184256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [r19.09] qemu: add patches for CVE-2019-13164 & CVE-2019-14378
Date: Sun, 27 Oct 2019 20:10:36 +0000
Message-ID: <69925.c546729422@nixpkgs.nixlore.dev>
In-Reply-To: <69925@nixpkgs.nixlore.dev>
References: <69925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69925#issuecomment-546729422
X-GitHub-Login: t184256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Smoke testing: The patches apply correctly, building `qemu` passes, <nixos/tests/simple.nix> executes OK with the patches applied.

Patch review: First patch is, unfortunately, too complicated for me to follow, the second one is trivial and tame.
