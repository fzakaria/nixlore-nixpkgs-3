From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: reintroduce sshd uid (fixes #10088)
Date: Sat, 21 May 2016 19:23:18 +0000
Message-ID: <15391.c220795786@nixpkgs.nixlore.dev>
In-Reply-To: <15391@nixpkgs.nixlore.dev>
References: <15391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15391#issuecomment-220795786
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@womfoo ordering is imposed by `stringAfter`: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/users-groups.nix#L504
