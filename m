From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mixx: Build with libshout 2.4.1
Date: Mon, 16 Mar 2020 18:16:07 +0000
Message-ID: <82624.c599688708@nixpkgs.nixlore.dev>
In-Reply-To: <82624@nixpkgs.nixlore.dev>
References: <82624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82624#issuecomment-599688708
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `libshout` is a [bundled dependency](https://github.com/mixxxdj/mixxx/tree/e16b6a63b28eab4d3c3ce919ed661a91d7fc664d/lib/libshout), maybe it makes sense to use the bundled one instead, so that we avoid such incompatibilities in the future?

Other than that, which error did you get? I'm asking because maybe we can supply an upstream patch and use that one instead.
