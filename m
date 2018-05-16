From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Fix environment type -> allows overriding
Date: Wed, 16 May 2018 19:31:57 +0000
Message-ID: <38356.c389638768@nixpkgs.nixlore.dev>
In-Reply-To: <38356@nixpkgs.nixlore.dev>
References: <38356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38356#issuecomment-389638768
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't this get fixed for `globalEnvironment` too then? https://github.com/NixOS/nixpkgs/blob/f3fcf1b0a9b0398620b5fa9b40268ef651aa373e/nixos/modules/system/boot/systemd.nix#L518
