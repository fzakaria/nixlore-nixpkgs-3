From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: 2026.12.1 -> 2026.12.2
Date: Mon, 14 Dec 2026 20:27:27 +0000
Message-ID: <600547.c7712853665@nixpkgs.nixlore.dev>
In-Reply-To: <600547@nixpkgs.nixlore.dev>
References: <600547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600547#issuecomment-7712853665
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why does this PR add `meteorjson` and `meteorjson-orjson` alongside the original `orjson` package? Shouldn't they replace `orjson` (especially the latter)?

Home Assistant now depends on all three: https://github.com/home-assistant/core/blob/2026.12.2/pyproject.toml#L69-L75
