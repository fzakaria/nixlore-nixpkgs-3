From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add pkgs.haskell.devel
Date: Fri, 05 Jan 2018 15:35:17 +0000
Message-ID: <33465.r86934500@nixpkgs.nixlore.dev>
In-Reply-To: <33465@nixpkgs.nixlore.dev>
References: <33465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33465#pullrequestreview-86934500
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this code should live in a separate repository that comes with instructions how to register an overlay that adds it to the local configuration. I'd rather not integrate this code into Nixpkgs until it's clear that many people are using it.
