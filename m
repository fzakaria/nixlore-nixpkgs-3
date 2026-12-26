From: "r1w1s1" <r1w1s1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hyprscreenshot: 0.1.0 -> 0.1.1
Date: Sat, 26 Dec 2026 19:48:52 +0000
Message-ID: <607674.r6516721903@nixpkgs.nixlore.dev>
In-Reply-To: <607674@nixpkgs.nixlore.dev>
References: <607674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607674#pullrequestreview-6516721903
X-GitHub-Login: r1w1s1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226194852.8U6emGiHEqfGq8KzUgE5LXzB_y9_Ug_MtvRh29EZmug@z>

Ran `nixpkgs-review pr 607674` on `x86_64-linux`.

- 30 packages built successfully.
- 4 packages failed to build:
  - `hyprlandPlugins.hyprgrass`
  - `hyprlandPlugins.hyprsplit`
  - `hyprlandPlugins.hyprtasking`
  - `hyprlandPlugins.imgborders`

I independently reproduced all four build failures on the PR's base commit (`1afc0540e7a9`).

All three directly updated packages built successfully. No new build failures were identified.
