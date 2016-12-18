From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Unstable and 16.09 Release Channel Not Updating
Date: Sun, 18 Dec 2016 17:21:50 +0000
Message-ID: <21145.c267833849@nixpkgs.nixlore.dev>
In-Reply-To: <21145@nixpkgs.nixlore.dev>
References: <21145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21145#issuecomment-267833849
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further detail I sent #nixos:

> this is what user namespacing is allowing, which I think breaks posix:
> mkdir test; chmod 0000 test; touch test/foo
