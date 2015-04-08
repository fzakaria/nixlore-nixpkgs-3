From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing VM Installer Tests
Date: Wed, 08 Apr 2015 10:19:48 +0000
Message-ID: <7252.c90872053@nixpkgs.nixlore.dev>
In-Reply-To: <7252@nixpkgs.nixlore.dev>
References: <7252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7252#issuecomment-90872053
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't we remove the default altogether? I don't think it's needed, since `nixos/lib/eval-config.nix` always passes a system value.
