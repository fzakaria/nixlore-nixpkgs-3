From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/generate-config: Don't generate swap devices
Date: Wed, 03 Dec 2014 09:54:43 +0000
Message-ID: <5202.c65381657@nixpkgs.nixlore.dev>
In-Reply-To: <5202@nixpkgs.nixlore.dev>
References: <5202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5202#issuecomment-65381657
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still, it seems a strange design decision to auto-activate any swap partition systemd founds. Just the fact that swap can contain sensitive information...
