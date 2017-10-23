From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: custom pre- and post-procesing for docker images
Date: Mon, 23 Oct 2017 21:06:48 +0000
Message-ID: <30725.c338796861@nixpkgs.nixlore.dev>
In-Reply-To: <30725@nixpkgs.nixlore.dev>
References: <30725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30725#issuecomment-338796861
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I've overlooked things... There is already compression/decompression built-in
https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/docker/default.nix#L542

I'll leave this issue open for other two ideas, probably I'll have time to return back later.
