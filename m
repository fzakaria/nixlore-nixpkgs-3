From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyext: 0.6 -> 0.8
Date: Sat, 09 Mar 2019 19:54:18 +0000
Message-ID: <57128.c471216319@nixpkgs.nixlore.dev>
In-Reply-To: <57128@nixpkgs.nixlore.dev>
References: <57128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57128#issuecomment-471216319
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see, somehow i thought the order was `staging-next` -> `staging`, not the other way around. Anyhow, I change it back to `master`.

Yeah, I understand your confusion there, as we don't have it formally documented.

Only explaination we have currently would be is the [RFC](https://github.com/NixOS/rfcs/blob/master/rfcs/0026-staging-workflow.md).
