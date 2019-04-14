From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/digital-ocean-image: init
Date: Sun, 14 Apr 2019 21:29:00 +0000
Message-ID: <58464.c483059797@nixpkgs.nixlore.dev>
In-Reply-To: <58464@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464#issuecomment-483059797
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to successfully boot an image, set up ssh, and hostname, with this config:
https://github.com/arianvp/nixos-stuff/blob/master/modules/digitalocean/config.nix

Feel free to take inspiration from it, or else I'm also happy to provide a patchset myself on top of this PR
