From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to handle OBS plugins in nixpkgs?
Date: Sun, 12 Jan 2020 13:30:38 +0000
Message-ID: <61482.c573415597@nixpkgs.nixlore.dev>
In-Reply-To: <61482@nixpkgs.nixlore.dev>
References: <61482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61482#issuecomment-573415597
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned https://github.com/NixOS/nixpkgs/blob/a23a985594bf7c3eb543bdaf1e7a9c5b6ddd6099/pkgs/applications/video/obs-studio/wlrobs.nix#L1-L7

there is no wrapper yet, so plugins have to be installed somewhat manually.
