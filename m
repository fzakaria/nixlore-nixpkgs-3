From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: parted: build failure
Date: Tue, 05 Mar 2019 09:15:52 +0000
Message-ID: <56737.c469602083@nixpkgs.nixlore.dev>
In-Reply-To: <56737@nixpkgs.nixlore.dev>
References: <56737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56737#issuecomment-469602083
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Difficult to tell. I see that you have both 18.09 and master channels on your system. Mixing stable and unstable packages has occasionally created problems for me - for instance when the user environment and the NixOS system are on different releases. Overlays can also have weird side effects.
