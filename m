From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/none: remove
Date: Thu, 02 Apr 2020 18:21:05 +0000
Message-ID: <84037.c608025211@nixpkgs.nixlore.dev>
In-Reply-To: <84037@nixpkgs.nixlore.dev>
References: <84037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84037#issuecomment-608025211
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just stumbled upon this after my system failed to evaluate due to `sessionPackages` being empty. Maybe it should be documented in `nixos/modules/services/x11/desktop-managers/none.nix` that the [crossList logic](https://github.com/NixOS/nixpkgs/blob/252ca376fa7903f60b31498f8a41437daf7d9946/nixos/modules/services/x11/display-managers/default.nix#L402) requires it to be present?
