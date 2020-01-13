From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Status of Zen-kernel
Date: Mon, 13 Jan 2020 22:24:56 +0000
Message-ID: <74834.c573901820@nixpkgs.nixlore.dev>
In-Reply-To: <74834@nixpkgs.nixlore.dev>
References: <74834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74834#issuecomment-573901820
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Fuzen-py great. sadly i will not find time soon to look into it.

I have packaged a kernel that provides a new filesystem (bcachefs):

https://github.com/NixOS/nixpkgs/blob/5a1232908ce4bfa916a8c96ad31b56d1560af2c0/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix

I would take that as an example and change what's needed.
