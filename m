From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/desktops: deduplicate removePackagesByName
Date: Wed, 16 Jan 2019 23:59:21 +0000
Message-ID: <54124.c454990225@nixpkgs.nixlore.dev>
In-Reply-To: <54124@nixpkgs.nixlore.dev>
References: <54124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54124#issuecomment-454990225
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure whether it is okay to keep it in `gnome3`. On one hand, somewhere more central would make more sense since it is used by other DEs. But it is not very efficient function and moving to `lib` would cement it. Also we would probably need to create `lib/packages.nix` since this does not really fit anywhere.
