From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matplotlib: declare missing runtime packages
Date: Thu, 17 Mar 2016 00:56:42 +0000
Message-ID: <13939.c197626452@nixpkgs.nixlore.dev>
In-Reply-To: <13939@nixpkgs.nixlore.dev>
References: <13939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13939#issuecomment-197626452
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I want to make python packages from Nixpkgs available to use in a ipython notebook.

I want to be able to add/remove packages for this ipython environment without restarting the server or rebuilding nixos and rebooting. AFAIK there is no way other than using nix-env to solve this problem. 

And as I said before a nix-shell pulls in build dependencies, seems suboptimal?
