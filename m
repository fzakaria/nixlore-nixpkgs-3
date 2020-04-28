From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: run nginx-config-reload as the nginx user and group
Date: Tue, 28 Apr 2020 10:52:27 +0000
Message-ID: <85820.c620532276@nixpkgs.nixlore.dev>
In-Reply-To: <85820@nixpkgs.nixlore.dev>
References: <85820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85820#issuecomment-620532276
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should be shipping an `nginx` with strange patches to accommodate new features done of our developers would like to see upstream, but upstream has rejected. It's one thing to patch software for nix specific quirks, but this is entirely different.
