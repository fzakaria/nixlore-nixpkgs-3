From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting networking.firewall.checkReversePath prevents DHCP server to work
Date: Tue, 15 Dec 2015 07:34:33 +0000
Message-ID: <10101.c164673422@nixpkgs.nixlore.dev>
In-Reply-To: <10101@nixpkgs.nixlore.dev>
References: <10101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10101#issuecomment-164673422
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd really just turn this to `false`  by default. It's very painful for virtualisation software.
