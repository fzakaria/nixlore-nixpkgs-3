From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx module: listen directive
Date: Tue, 07 Aug 2018 17:26:27 +0000
Message-ID: <44623.c411136599@nixpkgs.nixlore.dev>
In-Reply-To: <44623@nixpkgs.nixlore.dev>
References: <44623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44623#issuecomment-411136599
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any advantage of having `listen 443` instead of `listen *:443`?
The only thing we might want to change in `vhost-options.nix` is setting `addr` to `*` by default, but we'll have to check whether that's compatible with Apache.
