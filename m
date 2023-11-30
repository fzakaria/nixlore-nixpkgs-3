From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: consul: cluster encryption key ends up in world-readable /nix/store
Date: Thu, 30 Nov 2023 14:59:07 +0000
Message-ID: <54334.c1833947611@nixpkgs.nixlore.dev>
In-Reply-To: <54334@nixpkgs.nixlore.dev>
References: <54334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54334#issuecomment-1833947611
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using extraConfigFiles is in fact the correct solution.
