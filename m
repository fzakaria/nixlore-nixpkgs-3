From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile: 2.0.11 -> 2.0.12
Date: Fri, 22 Jul 2016 08:48:24 +0000
Message-ID: <17159.c234489060@nixpkgs.nixlore.dev>
In-Reply-To: <17159@nixpkgs.nixlore.dev>
References: <17159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17159#issuecomment-234489060
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, `gnutls` also depends on `autogen`, and `autogen` depends on `guile`. 

I added the mass-rebuild tag since it triggers way to much work for my computer to run nox-review, and travis job will fail because of such long running jobs. If it is not massy enough, the tag can just be dropped.
