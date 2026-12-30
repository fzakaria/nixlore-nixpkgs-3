From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs/unsynapsed: init
Date: Wed, 30 Dec 2026 17:23:48 +0000
Message-ID: <609488.r6563879592@nixpkgs.nixlore.dev>
In-Reply-To: <609488@nixpkgs.nixlore.dev>
References: <609488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609488#pullrequestreview-6563879592
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I overlooked in the package is adding a `udevCheckHook`, so please add that the next time the package is updated.

Wouldn't the `vendorID` be only one, or a few? Should we have data validation on this?
