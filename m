From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: function to remove requirements.txt/setup.py constraints
Date: Thu, 22 Dec 2016 22:47:20 +0000
Message-ID: <21278.c268907790@nixpkgs.nixlore.dev>
In-Reply-To: <21278@nixpkgs.nixlore.dev>
References: <21278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21278#issuecomment-268907790
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can see the need in regards to the setup.py file. I've myself sometimes patched away a specific version pinning in a setup.py.

How do you see the use related to a requirements.txt file? Wouldn't this typically be used in a scenario to generate nix code e.g. via pip2nix or pypi2nix?
