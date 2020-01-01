From: "fourdragons" <fourdragons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nix-collect-garbage -d" should also cleanup boot entries
Date: Wed, 01 Jan 2020 07:00:53 +0000
Message-ID: <3542.c570028680@nixpkgs.nixlore.dev>
In-Reply-To: <3542@nixpkgs.nixlore.dev>
References: <3542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3542#issuecomment-570028680
X-GitHub-Login: fourdragons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this may have worked for older versions, it doesn't work for the current 19.09 version, which is all I have experience with. Collecting the garbage and rebuilding only adds yet another entry to the boot menu. The ONLY way I have of removing the boot entries is by doing a fresh install.
