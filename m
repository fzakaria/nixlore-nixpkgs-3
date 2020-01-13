From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to handle OBS plugins in nixpkgs?
Date: Mon, 13 Jan 2020 01:45:08 +0000
Message-ID: <61482.c573483528@nixpkgs.nixlore.dev>
In-Reply-To: <61482@nixpkgs.nixlore.dev>
References: <61482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61482#issuecomment-573483528
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey thanks @NilsIrl! Since filing this issue, I began packaging wlrobs and I include usage instructions on the readme at [nixpkgs-wayland](https://github.com/colemickens/nixpkgs-wayland).

I'm going to go ahead and close this out, especially since I no longer use OBS and it looks like native support is imminent at which point I will have no reason for plugins even if I went back to OBS. Someone else may wish to work on or track a proper issue for an OBS Plugin system in NixOS.
