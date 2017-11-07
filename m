From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: List-generations empty.
Date: Tue, 07 Nov 2017 14:10:24 +0000
Message-ID: <31351.c342493323@nixpkgs.nixlore.dev>
In-Reply-To: <31351@nixpkgs.nixlore.dev>
References: <31351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31351#issuecomment-342493323
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you mean to list system generations?

    nix-env --list-generations --profile /nix/var/nix/profiles/system
