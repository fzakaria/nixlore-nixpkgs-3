From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aria2 module not working
Date: Wed, 17 Jan 2018 23:59:49 +0000
Message-ID: <33991.c358490701@nixpkgs.nixlore.dev>
In-Reply-To: <33991@nixpkgs.nixlore.dev>
References: <33991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33991#issuecomment-358490701
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed it looks like it was forgotten https://github.com/NixOS/nixpkgs/pull/25181.

For now, you can add `<nixpkgs/nixos/modules/services/networking/aria2.nix>` to `imports` attribute in your configuration.

cc @indiscipline
