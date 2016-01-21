From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix on darwin
Date: Thu, 21 Jan 2016 01:18:04 +0000
Message-ID: <11798.c173420538@nixpkgs.nixlore.dev>
In-Reply-To: <11798@nixpkgs.nixlore.dev>
References: <11798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11798#issuecomment-173420538
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything looks good on Darwin. Can anyone help me navigate getting Linux and NixOS (and WIndows?) validation? I can wrangle VMs, but if there's existing infrastructure I'd rather use that.

ETA: Specifically, we need to check if `stage4` in every stdenv needs modification when calling `cc-wrapper`.
