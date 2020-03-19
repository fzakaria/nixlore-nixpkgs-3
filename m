From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 80.0.3987.132 -> 80.0.3987.149
Date: Thu, 19 Mar 2020 19:12:49 +0000
Message-ID: <82874.c601365768@nixpkgs.nixlore.dev>
In-Reply-To: <82874@nixpkgs.nixlore.dev>
References: <82874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82874#issuecomment-601365768
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @primeos If you're interested, in the future you can add me as an another potential tester for these two attributes. I have a fancy new 32-core 3970x threadripper that loves big parallel compile jobs like these.

Awesome, thank you very much for the offer! I've added you in https://github.com/NixOS/nixpkgs/issues/78450 :)

Can you also run/test Chromium on this system or is it headless? If you can run Chromium it might e.g. make sense if you'd test the PR for nixos-unstable and @Frostman for the stable channel (running `nixosTests.chromium` was fine so far, but it might be nice to quickly check WebGL (e.g. https://get.webgl.org/) and video+audio (e.g. YT) manually as well).
