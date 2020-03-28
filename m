From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrateTests: Fix link order test on darwin
Date: Sat, 28 Mar 2020 22:47:09 +0000
Message-ID: <83616.r383356215@nixpkgs.nixlore.dev>
In-Reply-To: <83616@nixpkgs.nixlore.dev>
References: <83616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83616#pullrequestreview-383356215
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks reasonable, assuming there's a reason to not properly link the example `libb` against `liba`.

Reviewed-by: LnL7 <LnL7@users.noreply.github.com>
