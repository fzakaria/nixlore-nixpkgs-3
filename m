From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add custom certificates to firefox
Date: Wed, 01 Aug 2018 07:25:40 +0000
Message-ID: <44291.c409477073@nixpkgs.nixlore.dev>
In-Reply-To: <44291@nixpkgs.nixlore.dev>
References: <44291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44291#issuecomment-409477073
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That article mentions [autoconfig.js](https://wiki.mozilla.org/CA:AddRootToFirefox#AutoConfig_via_JavaScript) as a possible solution, and this is doable. The article was last modified a year ago, so you should probably test it with the new firefox.

I am however concerned that this could be a security issue on a multi-seat system. One user could force another user to accept a certificate, so maybe this is more suited in [home-manager](https://github.com/rycee/home-manager)?
