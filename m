From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures: 19.09 edition
Date: Sun, 15 Sep 2019 21:56:17 +0000
Message-ID: <68361.c531602826@nixpkgs.nixlore.dev>
In-Reply-To: <68361@nixpkgs.nixlore.dev>
References: <68361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68361#issuecomment-531602826
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing qtwebengine 5.11 and 5.9 failing with `log limit exceeded`
* https://hydra.nixos.org/build/100791961
* https://hydra.nixos.org/build/100794081

I'm guessing a fix similar/same fix as https://github.com/NixOS/nixpkgs/pull/68434 could be used.
Though I'm not sure how to confirm it works without a hydra instance.

cc @matthewbauer @d-goldin
