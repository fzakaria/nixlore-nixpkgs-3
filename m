From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative printer configuration fails if printer unavailable
Date: Wed, 26 Feb 2020 13:10:57 +0000
Message-ID: <78535.c591418052@nixpkgs.nixlore.dev>
In-Reply-To: <78535@nixpkgs.nixlore.dev>
References: <78535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78535#issuecomment-591418052
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing is: My configuration is full of unavailable remote network printers of all sorts, IPP, remote cups, socket, even Canon's proprietary bjnp and *everything rebuilds fine*. :thinking: 

@snicket2100 could you post your full printer & cups config? I guess *something* is different to mine, which causes your configuration to actually contact the printers on adding them, while mine doesn't.
