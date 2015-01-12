From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Poor signal-to-noise ratio in nix build log
Date: Mon, 12 Jan 2015 11:11:17 +0000
Message-ID: <5723.c69555733@nixpkgs.nixlore.dev>
In-Reply-To: <5723@nixpkgs.nixlore.dev>
References: <5723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5723#issuecomment-69555733
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably something better fixed in Nix than in Nixpkgs. For instance, Nix could hide build output by default, and only show the last N lines if a build fails.
