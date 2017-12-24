From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Networking NAT is not working with firewall enabled
Date: Sun, 24 Dec 2017 23:43:51 +0000
Message-ID: <33030.c353807777@nixpkgs.nixlore.dev>
In-Reply-To: <33030@nixpkgs.nixlore.dev>
References: <33030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33030#issuecomment-353807777
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if it'll work but if you have time you could give it a try with `networking.firewall.checkReversePath = false;`, that might be the cause.
