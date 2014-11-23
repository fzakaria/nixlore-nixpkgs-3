From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: add kubernetes module
Date: Sun, 23 Nov 2014 00:32:38 +0000
Message-ID: <5088.c64101225@nixpkgs.nixlore.dev>
In-Reply-To: <5088@nixpkgs.nixlore.dev>
References: <5088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5088#issuecomment-64101225
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working on nixos tests for kubernetes, but i can't figure out why tests fail only under build, but works if running interactivelly with nixos-run-vms. You can see here example configuration https://github.com/offlinehacker/nixpkgs/blob/nixos/kubernetes_tests/nixos/tests/kubernetes.nix
