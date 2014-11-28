From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: add kubernetes module
Date: Fri, 28 Nov 2014 18:32:52 +0000
Message-ID: <5088.c64919928@nixpkgs.nixlore.dev>
In-Reply-To: <5088@nixpkgs.nixlore.dev>
References: <5088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5088#issuecomment-64919928
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get following error while testing kubernetes `dial tcp: lookup node: too many open files`. This error only shows up if running test with `nix-build`, it works if running interactivelly with test-driver. Does anybody know how can i fix this?
