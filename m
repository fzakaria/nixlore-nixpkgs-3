From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: Fixed tab completion with sudo
Date: Tue, 20 May 2014 15:04:46 +0000
Message-ID: <2705.c43638118@nixpkgs.nixlore.dev>
In-Reply-To: <2705@nixpkgs.nixlore.dev>
References: <2705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2705#issuecomment-43638118
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem is that sudo does not keep your env. Fixing that in sudoers might avoid this change in fish to rely on ~/.nix-profile etc.
