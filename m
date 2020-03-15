From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libarchive: link to zstd (split zstd output)
Date: Sun, 15 Mar 2020 14:51:50 +0000
Message-ID: <78910.c599220498@nixpkgs.nixlore.dev>
In-Reply-To: <78910@nixpkgs.nixlore.dev>
References: <78910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78910#issuecomment-599220498
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, by a quick test I believe it would.  (I haven't tried to actually do the build itself, just evaluated with meson+ninja instead of cmake.)
