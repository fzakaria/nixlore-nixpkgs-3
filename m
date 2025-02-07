From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/containers: custom network namespaces
Date: Fri, 07 Feb 2025 15:42:28 +0000
Message-ID: <71328.c2643280474@nixpkgs.nixlore.dev>
In-Reply-To: <71328@nixpkgs.nixlore.dev>
References: <71328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71328#issuecomment-2643280474
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

without declarative creation of netns done in https://github.com/NixOS/nixpkgs/pull/359352
I'm using [ifstate.nix](https://codeberg.org/m4rc3l/ifstate.nix/) to manage my network settings (including netns, see [ifstate.com](https://ifstate.net/) for more information)
