From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Move to libglvnd for OpenGL
Date: Mon, 19 Mar 2018 22:15:28 +0000
Message-ID: <37369.c374401307@nixpkgs.nixlore.dev>
In-Reply-To: <37369@nixpkgs.nixlore.dev>
References: <37369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37369#issuecomment-374401307
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not? libglvnd is configured to look into non-NixOS paths here: https://github.com/NixOS/nixpkgs/pull/37369/files#diff-9179be247d2ec19fbbf4b85e1ac99692R22 

That's only for `libva`, is it not? Seems like a hack that follows from the lack of `LD_FALLBACK_PATH` to me.
