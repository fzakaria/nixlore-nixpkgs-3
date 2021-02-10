From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Find a solution to distribute `mongodb` despite its license restrictions
Date: Wed, 10 Feb 2021 22:13:35 +0000
Message-ID: <83433.c777071249@nixpkgs.nixlore.dev>
In-Reply-To: <83433@nixpkgs.nixlore.dev>
References: <83433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83433#issuecomment-777071249
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is marked “unfree” does not necessarily match any specific definition of “unfree” (in particular, unfree redistribuable firmware is currently marked “free” so it's on hydra, so this really makes little sense).

That being said, the reason why the SSPL is currently marked “unfree” in nixpkgs is that the OSI, who are legal experts, said it's not open-source ([source](https://opensource.org/node/1099)) — I'm not sure whether the FSF ever took position on that matter, but I wouldn't be surprised if it were declared unfree by them too.
