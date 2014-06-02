From: "fmap" <fmap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Supplementary derivation for s3cmd, building from git HEAD.
Date: Mon, 02 Jun 2014 09:22:58 +0000
Message-ID: <2809.c44817132@nixpkgs.nixlore.dev>
In-Reply-To: <2809@nixpkgs.nixlore.dev>
References: <2809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2809#issuecomment-44817132
X-GitHub-Login: fmap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stable version is broken -- it doesn't handle `STDIN` uploads in a way consistent with documentation.
