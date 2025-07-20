From: "cshuaimin" <cshuaimin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapper: create subvols automatically
Date: Sun, 20 Jul 2025 13:50:18 +0000
Message-ID: <368449.c3094532773@nixpkgs.nixlore.dev>
In-Reply-To: <368449@nixpkgs.nixlore.dev>
References: <368449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368449#issuecomment-3094532773
X-GitHub-Login: cshuaimin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250720135018.Jo4HPmkY-DaertfAGzhra9gg_ZPLQeie00VTocoIPhg@z>

For those use tmpfs as /, this not works as
> (specifically: the root directory / is itself a subvolume). Otherwise, create a normal directory, in the same way as d.
