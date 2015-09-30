From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd service: allow override of AuthorizedKeysFiles
Date: Wed, 30 Sep 2015 18:03:52 +0000
Message-ID: <10155.c144492902@nixpkgs.nixlore.dev>
In-Reply-To: <10155@nixpkgs.nixlore.dev>
References: <10155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10155#issuecomment-144492902
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `authorizedKeysFiles = mkForce [ ... ]`.
