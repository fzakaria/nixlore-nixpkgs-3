From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeal: update to 0.1.1
Date: Mon, 18 May 2015 10:08:43 +0000
Message-ID: <7858.c103006345@nixpkgs.nixlore.dev>
In-Reply-To: <7858@nixpkgs.nixlore.dev>
References: <7858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7858#issuecomment-103006345
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO it's best to keep `fetchFromGitHub` :-) To continue the explanation: currently its implementation just composes URL and uses `fetchzip` [link](https://github.com/NixOS/nixpkgs/blob/3b913df21/pkgs/top-level/all-packages.nix#L372), but it may happen github changes how it offers downloads or we find a better way to fetch from them...
