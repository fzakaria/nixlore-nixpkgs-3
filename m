From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.03] pythonPackages.stem: unbroken
Date: Sat, 25 Apr 2020 16:33:01 +0000
Message-ID: <86008.c619405852@nixpkgs.nixlore.dev>
In-Reply-To: <86008@nixpkgs.nixlore.dev>
References: <86008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86008#issuecomment-619405852
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace This is the first time I've seen that particular error and I'm pretty sure it built on darwin when this identical diff was built by ofborg in #85642. Any chance this is an unrelated CI error?

I could try it again, be since this is now on `release-20.03` it's going to be different.

@GrahamcOfBorg build python37Packages.stem python38Packages.stem
