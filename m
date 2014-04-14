From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] The timeparsers library requires convertible == 1.0.*
Date: Mon, 14 Apr 2014 14:55:32 +0000
Message-ID: <2255.c40374873@nixpkgs.nixlore.dev>
In-Reply-To: <2255@nixpkgs.nixlore.dev>
References: <2255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2255#issuecomment-40374873
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oliver Charles writes:

> I believe that when we have multiple versions of things, the
> convention is that we don't use default.nix at all.

Yes, exactly. File names "default.nix" and "x.y.z.nix" should not be
mixed in the same directory. If a second version of convertible is
added, then the file of the original version should be renamed to use
its version number rather than default.nix.
