From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide better defaults for packages with plugins or useful hints
Date: Sat, 05 Apr 2014 17:55:55 +0000
Message-ID: <2021.c39645698@nixpkgs.nixlore.dev>
In-Reply-To: <2021@nixpkgs.nixlore.dev>
References: <2021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2021#issuecomment-39645698
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think for now we should settle on the convention that the "default" version be given the plain name and other versions (even if less featureful) should be given different names, and start adapting packages accordingly.

It might be interesting to use `meta.suggested` or some such for suggestions, though that belongs in the `nix` issue tracker I think.

Is there some specific action or discussion needed for this issue?
