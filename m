From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: keras
Date: Tue, 15 Dec 2026 10:40:18 +0000
Message-ID: <602552.c7732040539@nixpkgs.nixlore.dev>
In-Reply-To: <602552@nixpkgs.nixlore.dev>
References: <602552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602552#issuecomment-7732040539
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds on master (and unstable soon)
https://hydra.nixos.org/job/nixos/unstable/nixpkgs.python313Packages.keras.x86_64-linux/all

was broken due to dependency failure https://github.com/NixOS/nixpkgs/issues/600372
