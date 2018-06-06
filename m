From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Switch Nixpkgs to using more NetBSD stuff for MUSL
Date: Wed, 06 Jun 2018 03:37:28 +0000
Message-ID: <41320.c394930014@nixpkgs.nixlore.dev>
In-Reply-To: <41320@nixpkgs.nixlore.dev>
References: <41320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41320#issuecomment-394930014
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If only stuff under `netbsd` will depend on `netbsd.compat`, then it seems OK to leave this as is.
