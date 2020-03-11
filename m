From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers can depend on arbitrary systemd services
Date: Wed, 11 Mar 2020 10:08:02 +0000
Message-ID: <82102.c597546253@nixpkgs.nixlore.dev>
In-Reply-To: <82102@nixpkgs.nixlore.dev>
References: <82102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82102#issuecomment-597546253
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oof, I totally misinterpreted the patch, sorry!

One question though: is there any reason why you don't do `systemd.services.docker-container.after = []`?

Also, I think that if we merge this, we should probably provide options for `after` and `requires` as you suggested.
