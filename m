From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: add 'lib' to module template
Date: Tue, 18 Nov 2014 08:40:09 +0000
Message-ID: <5016.c63437801@nixpkgs.nixlore.dev>
In-Reply-To: <5016@nixpkgs.nixlore.dev>
References: <5016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5016#issuecomment-63437801
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor No, it's not going away. `pkgs.lib` in modules was problematic because it causes a circularity evaluating the option nixpkgs.config.
