From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lua: std._debug / std.normalize rename + move to automated.
Date: Thu, 21 Mar 2019 19:48:49 +0000
Message-ID: <57945.c475377150@nixpkgs.nixlore.dev>
In-Reply-To: <57945@nixpkgs.nixlore.dev>
References: <57945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57945#issuecomment-475377150
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why it fails, but adding `preInstall = '' mkdir $out '';` seems to work.

FYI. there's a bunch of whitespace in generated-packages.nix
