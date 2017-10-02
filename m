From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-utils: 0.29 -> 0.30
Date: Mon, 02 Oct 2017 08:46:11 +0000
Message-ID: <30018.c333475143@nixpkgs.nixlore.dev>
In-Reply-To: <30018@nixpkgs.nixlore.dev>
References: <30018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30018#issuecomment-333475143
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos/tests/cloud-init.nix` does not test that `growpart` really works because it boots a VM without partitions, so I'm not very confident.
