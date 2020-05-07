From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-oss: init at 1.44.2
Date: Thu, 07 May 2020 10:49:02 +0000
Message-ID: <86122.c625178880@nixpkgs.nixlore.dev>
In-Reply-To: <86122@nixpkgs.nixlore.dev>
References: <86122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86122#issuecomment-625178880
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have generalized this a bit and made `vscode-oss` part of `vscode` folder as we have for `vscodium`. I have also generalized `vscode-with-extensions` so you can now call `vscode.withExtensions` or `vscode-oss.withExtensions` you get the idea.
> 
> @Mic92 Good news is also `vscode-remote` now works as soon as i set `extensionAllowedProposedApi` option in `product.json`. I do not see that being a problem, since it only whitelists which additional api-s are allowed (you can still not use them) and extensions are not installed by default anyway.
> 
> Telemetry is also disabled by default now.

Ok. Than we could actually drop the proprietary build. What do you think?
