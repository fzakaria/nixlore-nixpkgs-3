From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] [WIP] oslo-config: 4.13.2 -> 5.1.0
Date: Tue, 12 Dec 2017 20:39:33 +0000
Message-ID: <32602.c351187076@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602#issuecomment-351187076
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh would it be okay to copy the derivation as pythonPackage (instead of pythonApplication) to `python-packages.nix` ? however i am not totally sure if it is possible to override the derivation in all-packages.nix to make the name look "correct" instead of `pythonXPackages.reno`

edit: have a look at 9d3b8cf40b84159675b89133991d360ac4e1b2ad
