From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CodiMD: init at 1.2.0, add module & test
Date: Fri, 14 Sep 2018 17:26:25 +0000
Message-ID: <46655.c421428444@nixpkgs.nixlore.dev>
In-Reply-To: <46655@nixpkgs.nixlore.dev>
References: <46655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46655#issuecomment-421428444
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unexpected error: command failed with exit code 1 on x86_64-linux

Because of my recent change in the upstream PR to CodiMD, which I include via `fetchpatch`, the hash changed.
