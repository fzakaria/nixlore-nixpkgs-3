From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinc-haskell: init at 20160419
Date: Sun, 24 Apr 2016 14:30:02 +0000
Message-ID: <14873.c213969526@nixpkgs.nixlore.dev>
In-Reply-To: <14873@nixpkgs.nixlore.dev>
References: <14873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14873#issuecomment-213969526
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package has the same package name as tinc (the VPN software), so it breaks upgrades with `nix-env -u`.
