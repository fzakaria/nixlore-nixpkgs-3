From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcm: drop
Date: Fri, 25 Dec 2026 01:18:03 +0000
Message-ID: <606880.r6502807589@nixpkgs.nixlore.dev>
In-Reply-To: <606880@nixpkgs.nixlore.dev>
References: <606880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606880#pullrequestreview-6502807589
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems like a drop we probably can even backport to 26.11 without it beeing considered breaking.

[nixpkgs.qcm.aarch64-linux](https://hydra.nixos.org/job/nixos/unstable/nixpkgs.qcm.aarch64-linux): https://hydra.nixos.org/build/358662237
[nixpkgs.qcm.x86_64-linux](https://hydra.nixos.org/job/nixos/unstable/nixpkgs.qcm.x86_64-linux): https://hydra.nixos.org/build/358661765
[qcm.x86_64-linux](https://hydra.nixos.org/job/nixpkgs/unstable/qcm.x86_64-linux): https://hydra.nixos.org/build/358695677
[qcm.aarch64-linux](https://hydra.nixos.org/job/nixpkgs/unstable/qcm.aarch64-linux) : https://hydra.nixos.org/build/358695676

Thanks :)

Reviewed-by: herbetom <herbetom@users.noreply.github.com>
