From: "rongcuid" <rongcuid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Attempted to add KMix for KDE 5
Date: Tue, 31 Jan 2017 17:47:18 +0000
Message-ID: <22307.c276437481@nixpkgs.nixlore.dev>
In-Reply-To: <22307@nixpkgs.nixlore.dev>
References: <22307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22307#issuecomment-276437481
X-GitHub-Login: rongcuid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before I test install the pkg into my system... I see that CMake says it does not find optional deps like ALSA or Pulseaudio. Now I am testing in a `nix-shell`, so I didn't bring in the dependencies. However, do I need to add both to support all possible systems? Or will nix be intelligent enough to detect what's on my system and link those if present?

The compilation looks fine for now.
