From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix dockertools.pullImage on darwin
Date: Mon, 18 Jun 2018 03:45:27 +0000
Message-ID: <41908.c397934811@nixpkgs.nixlore.dev>
In-Reply-To: <41908@nixpkgs.nixlore.dev>
References: <41908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41908#issuecomment-397934811
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I understand the failure, but it looks to me that like there's a nixos test for docker-tools, and some derivations it depends on failed to build.  Is that right?
