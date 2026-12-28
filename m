From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-telegram: fix build by disabling pythonMetadataCheckPhase
Date: Mon, 28 Dec 2026 21:18:26 +0000
Message-ID: <608445.r6536617273@nixpkgs.nixlore.dev>
In-Reply-To: <608445@nixpkgs.nixlore.dev>
References: <608445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608445#pullrequestreview-6536617273
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Fix it properly. Make sure https://github.com/mautrix/telegram/blob/v0.15.3/mautrix_telegram/get_version.py doesn't add the `+dev` suffix.
