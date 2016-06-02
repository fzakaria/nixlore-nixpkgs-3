From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv: better script integration (script dependencies)
Date: Thu, 02 Jun 2016 18:40:49 +0000
Message-ID: <15936.c223383558@nixpkgs.nixlore.dev>
In-Reply-To: <15936@nixpkgs.nixlore.dev>
References: <15936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15936#issuecomment-223383558
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really in favour of such wrappers because they have no discoverability, and no way to use them from `nix-env`. Might be better to keep them out of Nixpkgs until we have some mechanism for supporting plugins in a general way. (There is a vague item about this in Nix UI improvements plan @ https://gist.github.com/edolstra/efcadfd240c2d8906348.)
