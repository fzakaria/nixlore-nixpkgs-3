From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf: remove 3.4 and 3.5
Date: Sat, 22 Jun 2019 21:02:46 +0000
Message-ID: <63663.c504698132@nixpkgs.nixlore.dev>
In-Reply-To: <63663@nixpkgs.nixlore.dev>
References: <63663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63663#issuecomment-504698132
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just added a commit that removes an obsolete compiler option, which only applied to GCC 6. The only reason this causes a rebuild is because the `NIX_CFLAGS_COMPILE` attribute was removed rather than being an empty string.
