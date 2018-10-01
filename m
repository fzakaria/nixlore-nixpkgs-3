From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mixing per interface TCP firewall rules with global UDP rules fails
Date: Mon, 01 Oct 2018 09:23:58 +0000
Message-ID: <47580.c425842860@nixpkgs.nixlore.dev>
In-Reply-To: <47580@nixpkgs.nixlore.dev>
References: <47580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47580#issuecomment-425842860
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my opinion this should work, as the behavior at the moment is rather unexpected.

I'll see if I can improve nixos/tests/firewall.nix to detected this issue.
