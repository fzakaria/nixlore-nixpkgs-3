From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document NIX_REMOTE_SYSTEMS
Date: Sat, 15 Apr 2017 01:44:42 +0000
Message-ID: <21517.c294264731@nixpkgs.nixlore.dev>
In-Reply-To: <21517@nixpkgs.nixlore.dev>
References: <21517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21517#issuecomment-294264731
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is nix feature, not nixos feature. It's documented in http://nixos.org/nix/manual/#chap-distributed-builds

NixOS as far as I could find uses buildMachines and distributedBuilds configuration attributes (they are not very well documented).

I think this ticket should be closed or a reference should be created to Nix manual.
