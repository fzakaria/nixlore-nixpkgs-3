From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add recurseOnHydra function
Date: Tue, 17 Jul 2018 15:30:50 +0000
Message-ID: <43670.c405624849@nixpkgs.nixlore.dev>
In-Reply-To: <43670@nixpkgs.nixlore.dev>
References: <43670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43670#issuecomment-405624849
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But that also means those packages are all undiscoverable now?

Yes but you can always do ```nix-env -qa -f . -A pythonDocs``` if you know the attribute name. There's definitely a tradeoff. If this were accepted we would probably want to add more things to package.json like was done here: https://github.com/NixOS/nixos-homepage/pull/201
