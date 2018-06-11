From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pruneLibtoolFiles: init setup hook
Date: Mon, 11 Jun 2018 02:34:05 +0000
Message-ID: <41819.c396106572@nixpkgs.nixlore.dev>
In-Reply-To: <41819@nixpkgs.nixlore.dev>
References: <41819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41819#issuecomment-396106572
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, triton has opted to discover and replace `-L` flags in libtool and pkgconfig files: https://github.com/triton/triton/blob/a8b6386c/pkgs/build-support/setup-hooks/absolute-libtool.sh . (This works for closure reduction too because original `-L` flags are deleted.)
