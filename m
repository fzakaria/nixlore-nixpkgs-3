From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium build cycling on Hydra
Date: Wed, 31 Oct 2018 07:34:29 +0000
Message-ID: <49442.c434588920@nixpkgs.nixlore.dev>
In-Reply-To: <49442@nixpkgs.nixlore.dev>
References: <49442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49442#issuecomment-434588920
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/tmp(fs)`: a superficial search in [configs](https://github.com/NixOS/nixos-org-configurations) suggested that only `ike` uses it, and that one doesn't have the `"big-parallel"` feature (so shouldn't get chromium).
