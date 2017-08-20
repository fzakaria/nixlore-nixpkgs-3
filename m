From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Empy array workaround for native stdenv
Date: Sun, 20 Aug 2017 14:27:35 +0000
Message-ID: <28415.c323588371@nixpkgs.nixlore.dev>
In-Reply-To: <28415@nixpkgs.nixlore.dev>
References: <28415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28415#issuecomment-323588371
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this is a mass-rebuild change, it should be merged into staging rather than master. @bnikolic can you change it to staging? If the changes make sense (they look sensible to me) it can be merged there and will be built on hydra.
