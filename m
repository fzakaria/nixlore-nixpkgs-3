From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sable-desktop: init at 26.12.3
Date: Sat, 28 Nov 2026 03:38:13 +0000
Message-ID: <573087.c7233236447@nixpkgs.nixlore.dev>
In-Reply-To: <573087@nixpkgs.nixlore.dev>
References: <573087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573087#issuecomment-7233236447
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128033813.m9A1iP_WgM7BX9w2hsp06QZ8qiU5T6_phlrfdmbccII@z>

cc: @LashaKamadadze are you there? Also instead of ``makeWrapper`` it should be ``makeBinaryWrapper`` since this doesn't need runtime shell expansion.
