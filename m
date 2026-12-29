From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssh: 10.6p2 -> 10.7p2
Date: Tue, 29 Dec 2026 20:55:18 +0000
Message-ID: <608642.rc5091034711@nixpkgs.nixlore.dev>
In-Reply-To: <608642.rc5079081724@nixpkgs.nixlore.dev>
References: <608642@nixpkgs.nixlore.dev> <608642.rc5079081724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608642#discussion_r5091034711
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix

In that case you could also rename the nix option to `withExperimentalLdns` to make sure users are put on notice without annoying anyone too much.
