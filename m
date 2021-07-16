From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (ZSH?) JAVA_HOME isn't set correctly when installed to the system profile
Date: Fri, 16 Jul 2021 11:47:33 +0000
Message-ID: <13653.c881388431@nixpkgs.nixlore.dev>
In-Reply-To: <13653@nixpkgs.nixlore.dev>
References: <13653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13653#issuecomment-881388431
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xpe Oops, I assumed a new user trying to understand the code... For a new user trying to configure NixOS, they'd want to put `programs.java.enable = true;` in `/etc/nixos/configuration.nix`
