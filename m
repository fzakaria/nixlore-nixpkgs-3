From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ec2 tools cannot be installed
Date: Tue, 19 Jan 2016 12:42:32 +0000
Message-ID: <12466.c172841379@nixpkgs.nixlore.dev>
In-Reply-To: <12466@nixpkgs.nixlore.dev>
References: <12466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12466#issuecomment-172841379
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue might be that it's marked as unfree, so you need to set `{ allowUnfree = true; }` in ~/.nixpkgs/config.nix. I continue to hate that mechanism with a passion :smile:
