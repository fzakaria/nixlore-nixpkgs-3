From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc.x86_64-darwin broken on master
Date: Sat, 21 Apr 2018 09:48:56 +0000
Message-ID: <39177.c383281917@nixpkgs.nixlore.dev>
In-Reply-To: <39177@nixpkgs.nixlore.dev>
References: <39177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39177#issuecomment-383281917
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure, these are usually either timing issues when a builder is under load or cases where eg. a test tries to use the same ports as a different different build.

https://hydra.nixos.org/build/73034383
