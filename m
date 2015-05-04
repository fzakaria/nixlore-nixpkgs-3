From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X won't start with Nvidia or Nouveau drivers on GTX 860M
Date: Mon, 04 May 2015 19:08:30 +0000
Message-ID: <7696.c98818541@nixpkgs.nixlore.dev>
In-Reply-To: <7696@nixpkgs.nixlore.dev>
References: <7696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7696#issuecomment-98818541
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it fails again can you provide a snippet of the X.0.log, if it updated to the unstable channel it should have 346.xx instead of 340.xx, in the paths in the log, e.g. `Loading /nix/store/3536xcs59rhrdkj6h286y9pxngv1xnf2-nvidia-x11-340.65-3.14.34/...`
