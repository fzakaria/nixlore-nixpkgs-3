From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Add `buildNixShellImage`
Date: Tue, 26 Jan 2021 00:36:52 +0000
Message-ID: <78967.c767203126@nixpkgs.nixlore.dev>
In-Reply-To: <78967@nixpkgs.nixlore.dev>
References: <78967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78967#issuecomment-767203126
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to above things, I also changed the derivation output variables to point directly at the correct `/nix/store` path, which allows `placeholder` to work correctly (tested with `bluez-alsa`). I also set a default name for the image.
