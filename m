From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] release: don't build broken packages, don't build tested on unsupported systems
Date: Thu, 04 Sep 2014 09:35:01 +0000
Message-ID: <3953.c54440647@nixpkgs.nixlore.dev>
In-Reply-To: <3953@nixpkgs.nixlore.dev>
References: <3953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3953#issuecomment-54440647
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti supportedSystems is an input to the release-combined.nix expression, which means you can override it from hydra.
