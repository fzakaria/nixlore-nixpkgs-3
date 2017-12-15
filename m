From: "nickbeljaev" <nickbeljaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] solvespace2x: init at 2.x
Date: Fri, 15 Dec 2017 12:26:58 +0000
Message-ID: <32651.c351993894@nixpkgs.nixlore.dev>
In-Reply-To: <32651@nixpkgs.nixlore.dev>
References: <32651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32651#issuecomment-351993894
X-GitHub-Login: nickbeljaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, edef1c. When I need in working solvespace I print nix-env -iA nixos.solvespace and got ver 2.0 with more bugs, then I pull nixpkgs tree and nix-build -A solvespace -> got prog which output "Illegal operation" and finished. Then I pull solvespace tree and find variant which got me solvespce ver2.3 without obvius bugs. At this time my needs sucessfull. But since sharing our duty, I copy and modification Your default.nix for this old but stable branch in separate 2.x.nix and push req. I'm not expert in Nixpkgs, and sorry if broken tradition, but may be other users like draw in solvespace too?
