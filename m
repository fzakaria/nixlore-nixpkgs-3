From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sysdig crashes with segmentation fault
Date: Fri, 08 Dec 2017 21:41:52 +0000
Message-ID: <32485.c350379283@nixpkgs.nixlore.dev>
In-Reply-To: <32485@nixpkgs.nixlore.dev>
References: <32485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32485#issuecomment-350379283
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not crash for me. Make sure that you have enabled it with `programs.sysdig.enable = true;` in `configuration.nix` (and not in any other way).
