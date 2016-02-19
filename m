From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Fri, 19 Feb 2016 18:15:11 +0000
Message-ID: <9415.c186342699@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-186342699
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I was thinking mostly of permissions and containment on non-NixOS systems
- the user has permissions required to setup things under _/nix/_*
- nix is fully contained under _/nix_\* so it can't conflict with anything else and removing _/nix_\* removes it
