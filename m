From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong shell in /etc/passwd for isNormalUser = false
Date: Mon, 04 Jul 2016 13:47:33 +0000
Message-ID: <16428.c230294657@nixpkgs.nixlore.dev>
In-Reply-To: <16428@nixpkgs.nixlore.dev>
References: <16428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16428#issuecomment-230294657
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just found out that the pkgs.shadow program doesn't export the shellPath passthrough for some reason.
