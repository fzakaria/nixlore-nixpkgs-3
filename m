From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Don't fail if the default value of an option for the manual cannot be evaluated.
Date: Tue, 07 Apr 2015 12:14:39 +0000
Message-ID: <6218.c90530834@nixpkgs.nixlore.dev>
In-Reply-To: <6218@nixpkgs.nixlore.dev>
References: <6218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6218#issuecomment-90530834
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or exclude modules altogether (e.g. in `module-list.nix`) if they are not supported on a particular platform.
