From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Podman packaging impurities
Date: Wed, 29 Apr 2020 22:51:02 +0000
Message-ID: <86245.c621509179@nixpkgs.nixlore.dev>
In-Reply-To: <86245@nixpkgs.nixlore.dev>
References: <86245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86245#issuecomment-621509179
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given podman's rootless container support, I doubly expected `nix-shell -p podman` to give a usable podman.

Is this expected to work without registry and policy files in `/etc/containers`?
