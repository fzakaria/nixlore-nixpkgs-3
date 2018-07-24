From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: do jumbo builds
Date: Tue, 24 Jul 2018 18:36:47 +0000
Message-ID: <43658.r140025105@nixpkgs.nixlore.dev>
In-Reply-To: <43658@nixpkgs.nixlore.dev>
References: <43658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43658#pullrequestreview-140025105
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Reading through https://chromium.googlesource.com/chromium/src/+/lkcr/docs/jumbo.md this looks fairly safe. I would definitely recommend trying it in nixos-unstable. It has been blocking nixos-18.03 (https://hydra.nixos.org/job/nixos/release-18.03/nixos.tests.chromium.x86_64-linux) so might be worth backporting as well.

Reviewed-by: matthewbauer <matthewbauer@users.noreply.github.com>
