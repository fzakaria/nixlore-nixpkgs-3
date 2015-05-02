From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improvements to the clementine package.
Date: Sat, 02 May 2015 13:45:32 +0000
Message-ID: <7640.c98360613@nixpkgs.nixlore.dev>
In-Reply-To: <7640@nixpkgs.nixlore.dev>
References: <7640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7640#issuecomment-98360613
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jraygauthier Maintainer here. Can you explain how the Spotify un-bundling works? Clementine must detect libspotify at build-time so it can build its Spotify client blob, the non-GPL part of the package. The only way we can build a Clementine that can enable or disable Spotify at runtime is if the whole build is non-GPL. Have you tested Clementine with Spotify? You didn't mention it in your PR, so I wasn't sure. Thanks!
