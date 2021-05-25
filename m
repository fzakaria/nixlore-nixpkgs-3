From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fsBefore does not recognise one filesystem as depending on another filesystem in the case of bind mounts where the source of the bind mount is not itself a mount point
Date: Tue, 25 May 2021 13:42:25 +0000
Message-ID: <86955.c847881380@nixpkgs.nixlore.dev>
In-Reply-To: <86955@nixpkgs.nixlore.dev>
References: <86955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86955#issuecomment-847881380
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still an issue, and for me a fairly big one, since I can't generate secrets with agenix with my current setup:
https://github.com/ryantm/agenix/issues/45#issuecomment-847852593
https://github.com/nix-community/impermanence/issues/22#issuecomment-847879359
