From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Find a solution to distribute `mongodb` despite its license restrictions
Date: Fri, 03 Apr 2020 19:18:13 +0000
Message-ID: <83433.c608614380@nixpkgs.nixlore.dev>
In-Reply-To: <83433@nixpkgs.nixlore.dev>
References: <83433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83433#issuecomment-608614380
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We decided Hydra should not build unfree, redistributable software in Hydra at this point, with very few exceptions. The only exception at this point is unfree redistributable firmware.
