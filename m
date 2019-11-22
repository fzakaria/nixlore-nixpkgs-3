From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fontconfig: 2.12.6 -> 2.13.92
Date: Fri, 22 Nov 2019 21:37:46 +0000
Message-ID: <73795.c557703933@nixpkgs.nixlore.dev>
In-Reply-To: <73795@nixpkgs.nixlore.dev>
References: <73795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73795#issuecomment-557703933
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think fontconfig made breaking configuration changes in 2.13, so maybe `configVersion` should be bumped?

I guess that would be adding a new element. However, I'm not certain how this works in the first place in nixpkgs. Why do we have fontconfig 2.10?
