From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stage-1.nix fails to be built on nixos-unstable-small
Date: Wed, 20 Jun 2018 14:52:30 +0000
Message-ID: <42276.c398779899@nixpkgs.nixlore.dev>
In-Reply-To: <42276@nixpkgs.nixlore.dev>
References: <42276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42276#issuecomment-398779899
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Git bisect says the commit that broke the build is d72f22607acd26c04f4447f3db99946aa15f9fe2 from https://github.com/NixOS/nixpkgs/pull/38382.
