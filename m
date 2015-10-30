From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error on nix-env -u after channel update
Date: Fri, 30 Oct 2015 15:07:17 +0000
Message-ID: <10337.c152550286@nixpkgs.nixlore.dev>
In-Reply-To: <10337@nixpkgs.nixlore.dev>
References: <10337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10337#issuecomment-152550286
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@viric I've reverted it on the 15.09 branch, turns out it wasn't actually needed.
