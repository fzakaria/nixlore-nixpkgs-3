From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goxel: init at 0.7.2
Date: Mon, 15 Jan 2018 05:26:13 +0000
Message-ID: <33882.c357585970@nixpkgs.nixlore.dev>
In-Reply-To: <33882@nixpkgs.nixlore.dev>
References: <33882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33882#issuecomment-357585970
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is advertised to run on macOS, but I can't test it there. I'll remove `++ darwin` from `meta.platforms` if I can't find someone to test it there.

This shouldn't be merged until it's either been tested on darwin or darwin has been removed from platforms.
