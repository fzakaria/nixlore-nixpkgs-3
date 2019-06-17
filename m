From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: enable systemd-tmpfiles-setup and -clean for user sessions
Date: Mon, 17 Jun 2019 14:38:41 +0000
Message-ID: <62813.c502710712@nixpkgs.nixlore.dev>
In-Reply-To: <62813@nixpkgs.nixlore.dev>
References: <62813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62813#issuecomment-502710712
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg we might want to add a NixOS test for that. Could you do that?

In addition, maybe home-manager should trigger user-tmpfiles creation on activation, similar to https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/activation/switch-to-configuration.pl#L412

cc @rycee
