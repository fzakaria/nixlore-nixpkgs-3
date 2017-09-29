From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BCC tries to link against wrong kernel
Date: Fri, 29 Sep 2017 15:39:46 +0000
Message-ID: <17683.c333161409@nixpkgs.nixlore.dev>
In-Reply-To: <17683@nixpkgs.nixlore.dev>
References: <17683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17683#issuecomment-333161409
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 has made the correct installation simple (with `programs.bcc.enable = true;` in `configuration.nix`) in https://github.com/NixOS/nixpkgs/commit/44b6a1509daf214d292dadafaedf8fea994c12a5 .
