From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strata: init at 1.5.0
Date: Mon, 21 Dec 2026 09:58:27 +0000
Message-ID: <570118.c7908370832@nixpkgs.nixlore.dev>
In-Reply-To: <570118@nixpkgs.nixlore.dev>
References: <570118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570118#issuecomment-7908370832
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221095827.sOMagBpTyxliZ8FtN6xYy4lpNoUyZCDKwwB77nAM3cw@z>

There's a new version need to update.

Upstream also has packaging, please follow upstream as much as possible.

If it can't be tested, keep it the same as upstream: `doCheck = false;`

Avoid adding too many patches unless they're really necessary.
