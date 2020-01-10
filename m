From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.ormolu is broken
Date: Fri, 10 Jan 2020 14:07:56 +0000
Message-ID: <76638.c573049020@nixpkgs.nixlore.dev>
In-Reply-To: <76638@nixpkgs.nixlore.dev>
References: <76638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76638#issuecomment-573049020
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this as well and created a PR for it. Thanks for detailing the steps that were necessary for fixing it! #77439

Since it has been some time since I last contributed to NixOS, I would appreciate a review. I am not sure about removing ormolu from configuration-hackage2nix.yaml to mark it unbroken. @cdepillabout would you be so kind to take a look at it?
