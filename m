From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcWithPackages: fix env NIX_GHC_LIBDIR value
Date: Sun, 27 Nov 2016 22:07:11 +0000
Message-ID: <20731.c263151196@nixpkgs.nixlore.dev>
In-Reply-To: <20731@nixpkgs.nixlore.dev>
References: <20731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20731#issuecomment-263151196
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is the way to go. Since these paths are constructed `name-version` by upstream it’s probably even clearer now than before, right?
