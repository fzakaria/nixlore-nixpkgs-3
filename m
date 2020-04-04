From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.qiskit-aqua: init at 0.6.5
Date: Sat, 04 Apr 2020 09:37:04 +0000
Message-ID: <83447.r387684263@nixpkgs.nixlore.dev>
In-Reply-To: <83447@nixpkgs.nixlore.dev>
References: <83447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83447#pullrequestreview-387684263
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks like the aarch64 build is failing. Please restrict [`meta.platforms`](https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes) to x86-linux.
