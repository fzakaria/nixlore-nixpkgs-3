From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jitsi: patch RPATHs for missing libraries
Date: Wed, 16 Sep 2015 11:59:46 +0000
Message-ID: <9785.c140720304@nixpkgs.nixlore.dev>
In-Reply-To: <9785@nixpkgs.nixlore.dev>
References: <9785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9785#issuecomment-140720304
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can build for 32bit using `nix-build -A openjdk8 --argstr system i686-linux`. You need to resolve the conflicts.
