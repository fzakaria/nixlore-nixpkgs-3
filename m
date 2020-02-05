From: "Frostman" <Frostman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 79.0.3945.130 -> 80.0.3987.87
Date: Wed, 05 Feb 2020 02:24:18 +0000
Message-ID: <79242.c582211001@nixpkgs.nixlore.dev>
In-Reply-To: <79242@nixpkgs.nixlore.dev>
References: <79242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79242#issuecomment-582211001
X-GitHub-Login: Frostman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using NixOS in headless mode, so, can't test it fully. But `nixpkgs-review pr ...` worked fine for me and produced 4 binaries: chromium google-chrome google-chrome-beta google-chrome-dev

I've tested each of them with `chromium --headless --disable-gpu --screenshot https://nixos.org/` command.

`nixpkgs-review pr ...` took about 1h on my system (on half cores), so, I can signup for chromium patches testing if such headless test make sense for you folks. @grahamc @primeos
