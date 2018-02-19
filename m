From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use overlayfs by default for netboot and iso
Date: Mon, 19 Feb 2018 16:19:12 +0000
Message-ID: <35188.c366740212@nixpkgs.nixlore.dev>
In-Reply-To: <35188@nixpkgs.nixlore.dev>
References: <35188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35188#issuecomment-366740212
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this PR fix the issue with going OOM when running a nixos-install with too many packages pre-configured?

No. That's hopefully fixed by https://github.com/NixOS/nixpkgs/pull/34636.
