From: "tolbrino" <tolbrino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Custom nixpkgs channels
Date: Thu, 07 Aug 2014 14:02:28 +0000
Message-ID: <2793.c51475236@nixpkgs.nixlore.dev>
In-Reply-To: <2793@nixpkgs.nixlore.dev>
References: <2793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2793#issuecomment-51475236
X-GitHub-Login: tolbrino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to divert the topic a little bit here. But can packages from Hydra generated channels also be included as part of nix modules? Assuming a module defines a config.services.myApp, this would need to depend on the myApp package from Hydra. How would that work?
