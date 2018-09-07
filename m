From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: Deprecate top-level `{build,host,target}Platform`
Date: Fri, 07 Sep 2018 21:34:14 +0000
Message-ID: <46059.c419571865@nixpkgs.nixlore.dev>
In-Reply-To: <46059@nixpkgs.nixlore.dev>
References: <46059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46059#issuecomment-419571865
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks tarball generation:

https://hydra.nixos.org/build/81023481/
