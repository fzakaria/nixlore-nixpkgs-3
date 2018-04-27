From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam doesn't build
Date: Fri, 27 Apr 2018 19:56:17 +0000
Message-ID: <39607.c385077543@nixpkgs.nixlore.dev>
In-Reply-To: <39607@nixpkgs.nixlore.dev>
References: <39607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39607#issuecomment-385077543
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like the offending line: https://github.com/NixOS/nixpkgs/blob/1ba44cc9573266cd1bef4383accddab5aac6a818/pkgs/development/compilers/glslang/default.nix#L20

This could be related to what file system you are using?
