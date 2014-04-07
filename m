From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-bad: disable faac by default because it's unfree
Date: Mon, 07 Apr 2014 16:19:03 +0000
Message-ID: <2159.c39750944@nixpkgs.nixlore.dev>
In-Reply-To: <2159@nixpkgs.nixlore.dev>
References: <2159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2159#issuecomment-39750944
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that with faac enabled, this long packages are not built, and thus they are not evaluated and are not in the cache (am I wrong?): http://hydra.nixos.org/jobset/nixos/trunk-combined#tabs-errors
We're throwing away the CI for all those packages.
