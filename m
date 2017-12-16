From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camlistore: 0.9 -> perkeep 20170505
Date: Sat, 16 Dec 2017 12:24:32 +0000
Message-ID: <32697.c352180288@nixpkgs.nixlore.dev>
In-Reply-To: <32697@nixpkgs.nixlore.dev>
References: <32697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32697#issuecomment-352180288
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Go tests are fairly stable on non aarch64 ([linux](https://hydra.nixos.org/job/nixpkgs/trunk/go_1_8.x86_64-linux/all), [darwin](https://hydra.nixos.org/job/nixpkgs/trunk/go_1_8.x86_64-darwin/all)), they fail either due to thread exhaustion (e.g. https://hydra.nixos.org/build/65201151) or due to being starved on CPU.
