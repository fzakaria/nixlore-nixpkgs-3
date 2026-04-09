From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs implicit global configuration file is an hidden source of non reproducibility
Date: Thu, 09 Apr 2026 15:53:20 +0000
Message-ID: <62513.c4215599323@nixpkgs.nixlore.dev>
In-Reply-To: <62513@nixpkgs.nixlore.dev>
References: <62513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62513#issuecomment-4215599323
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Documented in https://nix.dev/guides/best-practices.html#reproducible-nixpkgs-configuration

Or you can enable pure eval if any impurity is a concern.
