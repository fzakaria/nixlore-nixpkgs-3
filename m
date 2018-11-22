From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-agents: init at 1.0.1
Date: Thu, 22 Nov 2018 22:06:38 +0000
Message-ID: <49892.c441126669@nixpkgs.nixlore.dev>
In-Reply-To: <49892@nixpkgs.nixlore.dev>
References: <49892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49892#issuecomment-441126669
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure about its location under `pkgs/applications/misc/`
It should rather be under `pkgs/tools/networking/` like openssh, lsh, mosh, dropbear, sshpass, ssh-ident, ... 

That would also change its position in `all-packages.nix` -> move up somewhere in the `### TOOLS` section
