From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: enable zstd support
Date: Sat, 02 Jan 2027 14:49:05 +0000
Message-ID: <543183.c8309435436@nixpkgs.nixlore.dev>
In-Reply-To: <543183@nixpkgs.nixlore.dev>
References: <543183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543183#issuecomment-8309435436
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke darwin stdenv:
https://hydra.nixos.org/build/359788581
(added a reference which isn't allowed by the current expression)
