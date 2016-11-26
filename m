From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcWithPackages: fix env NIX_GHC_LIBDIR value
Date: Sat, 26 Nov 2016 19:34:47 +0000
Message-ID: <20731.c263081457@nixpkgs.nixlore.dev>
In-Reply-To: <20731@nixpkgs.nixlore.dev>
References: <20731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20731#issuecomment-263081457
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the variable was broken by @Profpatsch's change 499e4e6393020443f7b3c485a67f0ba8e0205ea3. Hmm. Let me think about this for a moment.
