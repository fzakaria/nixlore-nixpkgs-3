From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Option to disable binary cache
Date: Sat, 19 Nov 2016 16:08:15 +0000
Message-ID: <20542.c261722474@nixpkgs.nixlore.dev>
In-Reply-To: <20542@nixpkgs.nixlore.dev>
References: <20542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20542#issuecomment-261722474
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These setting types are additive, i.e. all instances are collected and concatenated together.

IIRC it can be done by `nix.binaryCaches = lib.mkForce [ ];` or something similar.
