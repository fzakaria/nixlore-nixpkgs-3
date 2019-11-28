From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: fix dependencies
Date: Thu, 28 Nov 2019 09:20:34 +0000
Message-ID: <74390.c559409347@nixpkgs.nixlore.dev>
In-Reply-To: <74390@nixpkgs.nixlore.dev>
References: <74390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74390#issuecomment-559409347
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for missing this :bowing_woman:. I have tested this fix locally and it works.

I have written a test for the `wg-quick` service (https://github.com/xwvvvvwx/nixpkgs/commit/162be6006cbd25c4dead2b5b5eefc2d642e925ca) that should catch such regressions in the future, and will submit it as a PR once this fix is merged.
