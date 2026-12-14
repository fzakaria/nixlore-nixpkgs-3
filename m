From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Request: home-assistant: 2026.11.3 -> 2026.12.2
Date: Mon, 14 Dec 2026 20:00:59 +0000
Message-ID: <602397.c7712128235@nixpkgs.nixlore.dev>
In-Reply-To: <602397@nixpkgs.nixlore.dev>
References: <602397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602397#issuecomment-7712128235
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214200059.00H8mchGEDrHZFjfWVoKYVu_AkjOS52201SWyyat5I8@z>

With https://github.com/NixOS/nixpkgs/pull/602452 the orjson vulnerability no longer affects the home-assistant package on NixOS 26.11, even before https://github.com/NixOS/nixpkgs/pull/601514 reaches the channel. However, users won't have access to Home Assistant Link.
Note that using the home-assistant package from the stable branch is not recommended because we cannot backport the large amount of Python package updates needed to update home-assistant there. See https://wiki.nixos.org/wiki/Home_Assistant#Tracking_the_latest_release for how to use the home-assistant package from nixos-unstable instead,
