From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.lib.inNixShell giving false positives
Date: Tue, 20 Jun 2017 21:20:16 +0000
Message-ID: <9438.c309895154@nixpkgs.nixlore.dev>
In-Reply-To: <9438@nixpkgs.nixlore.dev>
References: <9438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9438#issuecomment-309895154
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hit me today too, nixops accidentally evaluating `shellHook` derivations instead of my actual contents. Is there a clean workaround by now?
