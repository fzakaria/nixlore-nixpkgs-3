From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ssm-session-manager-plugin: rename
Date: Wed, 13 May 2020 00:52:39 +0000
Message-ID: <87707.r410517202@nixpkgs.nixlore.dev>
In-Reply-To: <87707@nixpkgs.nixlore.dev>
References: <87707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87707#pullrequestreview-410517202
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The attribute name is still `ssm-session-manager-plugin`; you might want to adjust `pkgs/top-level/all-packages.nix`. Usually this would also involve adding an alias for the old name, but since it's only been in tree for a week I don't think that should be necessary :)

Edit: Oops, missed the previous comments, never mind...
