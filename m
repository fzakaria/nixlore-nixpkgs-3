From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: init as package
Date: Tue, 16 Oct 2018 18:22:16 +0000
Message-ID: <48122.c430344548@nixpkgs.nixlore.dev>
In-Reply-To: <48122@nixpkgs.nixlore.dev>
References: <48122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48122#issuecomment-430344548
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm strongly against this. These are not packages - they should be in the NixOS source tree, not in `pkgs`.
