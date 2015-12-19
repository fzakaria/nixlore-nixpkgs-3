From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs:Always import from /dev/disk/by-id
Date: Sat, 19 Dec 2015 21:31:55 +0000
Message-ID: <11668.c166027941@nixpkgs.nixlore.dev>
In-Reply-To: <11668@nixpkgs.nixlore.dev>
References: <11668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11668#issuecomment-166027941
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Baughn As a 3rd option, you can do a local git clone of the `NixOS/nixpkgs-channels` repository and apply the patch to your local clone (and then configure Nix to use the local clone, with `NIX_PATH`). This would allow you to use the `stable` channel with local modifications, but I understand it can be inconvenient...
