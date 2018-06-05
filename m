From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] at-spi2-atk, at-spi2-core, clutter-gtk, fribidi: updates, build with meson, adding updareScript
Date: Tue, 05 Jun 2018 16:42:25 +0000
Message-ID: <41365.c394779137@nixpkgs.nixlore.dev>
In-Reply-To: <41365@nixpkgs.nixlore.dev>
References: <41365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41365#issuecomment-394779137
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While we are at it.

Can you help me understand. I searched quite extensively texts and manuals.

If I run system in sandbox mode.

How does dependencies we provide correlate with runtime optional dependencies (aka additional tools that add functionality, for example codecs to FFmpeg), as I understand there is no jailing in the runtime, and at runtime application communicate with any applications normally. Maybe except for `buildInput` ones it uses by hash path.

Because I keep thinking about runtime optional deps/synergies while I look for dependencies to packages.
