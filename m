From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rustPlatform: increase build-speed of `checkPhase` for rust-packages
Date: Mon, 23 Mar 2020 23:52:49 +0000
Message-ID: <82342.c602921563@nixpkgs.nixlore.dev>
In-Reply-To: <82342@nixpkgs.nixlore.dev>
References: <82342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82342#issuecomment-602921563
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> EDIT3: Probably the most annoying side-effect of this change is rg, rg-edd1cb3b1163a7ff, and integration-3cd6ef3798b37d0e get installed to bin/ -- is there any way to reliably detect these hash-appended executables and not copy them?

Not sure yet. In case I have sufficient time, I will start investigating tomorrow :)
