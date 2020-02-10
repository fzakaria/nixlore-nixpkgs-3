From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libarchive: link to zstd (split zstd output)
Date: Mon, 10 Feb 2020 19:11:48 +0000
Message-ID: <78910.c584301139@nixpkgs.nixlore.dev>
In-Reply-To: <78910@nixpkgs.nixlore.dev>
References: <78910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78910#issuecomment-584301139
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that scheme works well, because pkg-config etc. point to the the output with (dynamic) libraries.

EDIT: to be clear, in that commit it gets into `$out/lib`, as usual.
