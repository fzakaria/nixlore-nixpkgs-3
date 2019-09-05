From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: Add system.copySystemConfiguration = true
Date: Thu, 05 Sep 2019 17:37:36 +0000
Message-ID: <67475.c528491109@nixpkgs.nixlore.dev>
In-Reply-To: <67475@nixpkgs.nixlore.dev>
References: <67475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67475#issuecomment-528491109
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@disassembler in my beginner times, I've lost `configuration.nix` once.

TBH I'd better prefer that `/etc/nixos` would be git-controlled (`git add . && git commit` on rebuild switch). It actually isn't something complicated to do - just a custom activationScript.
