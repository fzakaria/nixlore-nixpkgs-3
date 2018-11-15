From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-functions: remove recurseIntoAttrs
Date: Thu, 15 Nov 2018 16:07:20 +0000
Message-ID: <50405.c439093990@nixpkgs.nixlore.dev>
In-Reply-To: <50405@nixpkgs.nixlore.dev>
References: <50405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50405#issuecomment-439093990
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the real issue is that `pkgs/test` should not be included from `all-packages.nix`.
