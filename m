From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add system.nixos.stateVersion alias (18.03)
Date: Wed, 25 Jul 2018 18:30:58 +0000
Message-ID: <42749.c407852102@nixpkgs.nixlore.dev>
In-Reply-To: <42749@nixpkgs.nixlore.dev>
References: <42749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42749#issuecomment-407852102
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless there was a very compelling reason for renaming `system.stateVersion`, I'd say revert it.

@LnL7 Regarding users who may have already switched, well that's the risk of living on the unstable branch ;-)
