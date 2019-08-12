From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stm32loader: init at 0.5.0
Date: Mon, 12 Aug 2019 02:08:16 +0000
Message-ID: <66497.c520282345@nixpkgs.nixlore.dev>
In-Reply-To: <66497@nixpkgs.nixlore.dev>
References: <66497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66497#issuecomment-520282345
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've built everything locally, let's see how it goes on the builder

@GrahamcOfBorg build python37.pkgs.stm32loader python36.pkgs.stm32loader python35.pkgs.stm32loader python27.pkgs.stm32loader stm32loader
