From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slock: add configuration-hint to the description
Date: Mon, 15 Jan 2018 22:05:05 +0000
Message-ID: <33912.c357799446@nixpkgs.nixlore.dev>
In-Reply-To: <33912@nixpkgs.nixlore.dev>
References: <33912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33912#issuecomment-357799446
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not quite sure if a _package_ description is an appropriate place to mention NixOS specific options? I feel the description would at least need to qualify the instructions apply only when running NixOS (and not when using Nix (the package manager) on a different OS - don't know if this particular package is even usable in that context).
