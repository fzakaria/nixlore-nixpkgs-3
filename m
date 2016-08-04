From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-container: fix allow alternative nixos paths
Date: Thu, 04 Aug 2016 14:52:30 +0000
Message-ID: <15967.c237577630@nixpkgs.nixlore.dev>
In-Reply-To: <15967@nixpkgs.nixlore.dev>
References: <15967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15967#issuecomment-237577630
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand the need for this flag. Why not just set $NIX_PATH to point to the alternative NixOS tree?
