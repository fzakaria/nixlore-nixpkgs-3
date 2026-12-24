From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnidiff: init at 0.3.0
Date: Thu, 24 Dec 2026 12:42:03 +0000
Message-ID: <581923.rc5046305353@nixpkgs.nixlore.dev>
In-Reply-To: <581923.patch.3ddc5400d467@nixpkgs.nixlore.dev>
References: <581923@nixpkgs.nixlore.dev> <581923.patch.3ddc5400d467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581923#discussion_r5046305353
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omnidiff/package.nix b/pkgs/by-name/om/omnidiff/package.nix

This needs to be conditional on `stdenv.buildPlatform.canExecute stdenv.hostPlatform`
