From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-shell -p agda` fails
Date: Mon, 18 Feb 2019 14:55:39 +0000
Message-ID: <55964.c464761254@nixpkgs.nixlore.dev>
In-Reply-To: <55964@nixpkgs.nixlore.dev>
References: <55964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55964#issuecomment-464761254
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: https://github.com/NixOS/nixpkgs/pull/39318


It would make more sense I think to expose agda under the `agda` attribute, and move the current `agda` attribute to something like `agdaPackages`. That would maybe also clear confusion.
