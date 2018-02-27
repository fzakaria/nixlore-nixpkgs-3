From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpv: fix lua library paths and clean up
Date: Tue, 27 Feb 2018 17:57:37 +0000
Message-ID: <35885.c368968337@nixpkgs.nixlore.dev>
In-Reply-To: <35885@nixpkgs.nixlore.dev>
References: <35885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35885#issuecomment-368968337
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we need a `drmSupport = !stdenv.isDarwin`.
