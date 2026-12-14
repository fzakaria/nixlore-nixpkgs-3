From: "wangl-cc" <wangl-cc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] maa-assistant-arknights: 5.24.2 -> 6.23.4
Date: Mon, 14 Dec 2026 16:41:12 +0000
Message-ID: <575756.c7706476293@nixpkgs.nixlore.dev>
In-Reply-To: <575756@nixpkgs.nixlore.dev>
References: <575756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575756#issuecomment-7706476293
X-GitHub-Login: wangl-cc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the suggestion! I've added `__darwinAllowLocalNetworking = true;` and verified that all 21 previously failing tests now pass. I've also bumped MAA to 6.23.4. Could you take another look?
