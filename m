From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devpi-client: 2.3.2 -> 2.7.0
Date: Thu, 20 Oct 2016 08:28:23 +0000
Message-ID: <19699.c255041999@nixpkgs.nixlore.dev>
In-Reply-To: <19699@nixpkgs.nixlore.dev>
References: <19699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19699#issuecomment-255041999
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Fridh thanks! 
I was wondering why you disabled testing but when I tried enabling testing ( `checkPhase = "py.test"` ) together with the devpi-server - fat chance. it requires some other obscure magic to actually run the tests i am currently not willing to put more efforts in :)
