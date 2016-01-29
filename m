From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use nix-env from regular user
Date: Fri, 29 Jan 2016 12:11:25 +0000
Message-ID: <12399.c176725062@nixpkgs.nixlore.dev>
In-Reply-To: <12399@nixpkgs.nixlore.dev>
References: <12399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12399#issuecomment-176725062
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So you seem to be saying that there should be no differences between login shells and non-login shells, right? Because you _don't_ want to request a login shell, but you want everything to work anyway. Clearly that expectation cannot be met if the environment of login shells differs from non-login shells in any way.
