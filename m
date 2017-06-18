From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm does not follow the xserver keymap attributes
Date: Sun, 18 Jun 2017 01:40:57 +0000
Message-ID: <14318.c309251040@nixpkgs.nixlore.dev>
In-Reply-To: <14318@nixpkgs.nixlore.dev>
References: <14318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14318#issuecomment-309251040
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't we just unconditionally create the file if X is enabled in `nixos/modules/services/x11/xserver.nix`?
