From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iOS cross compilation is broken on libcxxabi
Date: Wed, 13 Jun 2018 20:32:14 +0000
Message-ID: <41906.c397076074@nixpkgs.nixlore.dev>
In-Reply-To: <41906@nixpkgs.nixlore.dev>
References: <41906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41906#issuecomment-397076074
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah @ericson2314 should have a commit soon.

This is what fixed it: https://github.com/obsidiansystems/nixpkgs/commit/7efc1121683862a5051676ee7059cf23f3d63f0e
