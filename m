From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R example fails with sh: jupyter: command not found
Date: Thu, 05 Jul 2018 15:25:13 +0000
Message-ID: <42904.c402760241@nixpkgs.nixlore.dev>
In-Reply-To: <42904@nixpkgs.nixlore.dev>
References: <42904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42904#issuecomment-402760241
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you need to install pythonPackages.jupyter for that example to work. You can add it to the shellR.nix file but I think it is currently broken on macOS.
