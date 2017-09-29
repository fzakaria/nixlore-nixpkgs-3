From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [17.09] bcc tools segfault
Date: Fri, 29 Sep 2017 15:41:36 +0000
Message-ID: <29913.c333161890@nixpkgs.nixlore.dev>
In-Reply-To: <29913@nixpkgs.nixlore.dev>
References: <29913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29913#issuecomment-333161890
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please try to install bcc by adding `programs.bcc.enable = true;` into your `configuration.nix` after updating to https://github.com/NixOS/nixpkgs/commit/44b6a1509daf214d292dadafaedf8fea994c12a5 .
