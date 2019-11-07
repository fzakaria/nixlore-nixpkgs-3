From: "cptrodolfox" <cptrodolfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hapistrano is broken
Date: Thu, 07 Nov 2019 15:46:38 +0000
Message-ID: <72983.c551137021@nixpkgs.nixlore.dev>
In-Reply-To: <72983@nixpkgs.nixlore.dev>
References: <72983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72983#issuecomment-551137021
X-GitHub-Login: cptrodolfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is related to the fact that one of the tests in hapistrano uses zsh with is not available to the nix-shell in the building process.
