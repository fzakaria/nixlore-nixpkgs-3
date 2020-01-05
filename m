From: "raisedbyfinches" <raisedbyfinches@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build Arpack in Julia
Date: Sun, 05 Jan 2020 20:28:09 +0000
Message-ID: <70536.c570944649@nixpkgs.nixlore.dev>
In-Reply-To: <70536@nixpkgs.nixlore.dev>
References: <70536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70536#issuecomment-570944649
X-GitHub-Login: raisedbyfinches
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tbenst my bad, I was using `nix-shell` rather than `nix-build`. Building it then dropping into the shell works fine. Consider the previous comment redacted.
