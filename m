From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: update to 69.0.3497.100 (and others), ran update.sh
Date: Fri, 28 Sep 2018 20:21:08 +0000
Message-ID: <47492.c425554820@nixpkgs.nixlore.dev>
In-Reply-To: <47492@nixpkgs.nixlore.dev>
References: <47492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47492#issuecomment-425554820
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47492&attempt_id=ae9881ce-e8c9-4e41-a9cc-ed23e90d25d4)

Attempted: chromium

Partial log (click to expand)
```
[1179/31340] STAMP obj/components/visitedlink/common/interfaces__parser.stamp
[1180/31340] STAMP obj/third_party/webrtc/modules/audio_processing/gain_control_interface.stamp
[1181/31340] STAMP obj/third_party/webrtc/modules/audio_processing/aec/aec.inputdeps.stamp
[1182/31340] CXX obj/components/url_formatter/top_domains/top_domain_generator/trie_entry.o
[1183/31340] CXX obj/third_party/webrtc/modules/audio_processing/aec/aec/aec_resampler.o
[1184/31340] STAMP obj/third_party/webrtc/modules/audio_processing/audio_processing.inputdeps.stamp
[1185/31340] CXX obj/third_party/webrtc/modules/audio_processing/aec/aec/echo_cancellation.o
building of '/nix/store/505q37n7p3gyd50r5hm7ygxwz2zmgsia-chromium-69.0.3497.100.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/zkyksmzgpl7c4gryr5wlcy2pawbw5amg-chromium-69.0.3497.100.drv': 1 dependencies couldn't be built
error: build of '/nix/store/zkyksmzgpl7c4gryr5wlcy2pawbw5amg-chromium-69.0.3497.100.drv' failed
```
