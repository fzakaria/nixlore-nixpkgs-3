From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use nix-env from regular user
Date: Fri, 29 Jan 2016 11:47:40 +0000
Message-ID: <12399.c176709929@nixpkgs.nixlore.dev>
In-Reply-To: <12399@nixpkgs.nixlore.dev>
References: <12399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12399#issuecomment-176709929
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a very common when configuring things for other users on a system that you have root access to. Regardless, it should be a _supported_ pattern - not every shell is a login shell.
