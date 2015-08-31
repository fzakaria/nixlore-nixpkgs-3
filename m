From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] accelio: fix i686-linux build
Date: Mon, 31 Aug 2015 04:48:53 +0000
Message-ID: <9570.c136250979@nixpkgs.nixlore.dev>
In-Reply-To: <9570@nixpkgs.nixlore.dev>
References: <9570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9570#issuecomment-136250979
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of those things I changed from `%lu` to `%llu` actually need to be changed to `PRIu64` (a macro from `<inttypes.h>`) to be portable. I'll fix it tomorrow.
