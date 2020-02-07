From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 79.0.3945.130 -> 80.0.3987.87
Date: Fri, 07 Feb 2020 13:43:46 +0000
Message-ID: <79242.c583394493@nixpkgs.nixlore.dev>
In-Reply-To: <79242@nixpkgs.nixlore.dev>
References: <79242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79242#issuecomment-583394493
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixpkgs-review pr ... took about 1h on my system (on half cores), so, I can signup for chromium patches testing if such headless test make sense for you folks. @grahamc @primeos

@Frostman Awesome, that would be absolutely great! :)
Can you also run NixOS VM tests on that machine? In that case you could run `nixosTests.chromium` to automatically test the build. If you can commit to this then I'd like to add you as `nixos-unstable` tester for `chromium` on `x86_64` in https://github.com/NixOS/nixpkgs/issues/78450.

Edit: @worldofpeace anything I should be aware of?
