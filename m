From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix secp256k1 broken package
Date: Thu, 28 May 2020 20:49:11 +0000
Message-ID: <88612.r420480663@nixpkgs.nixlore.dev>
In-Reply-To: <88612@nixpkgs.nixlore.dev>
References: <88612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88612#pullrequestreview-420480663
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The sed patch seems fragile, but seems harmless enough since the python package hasn't been updated since 2016.

Reviewed-by: chris-martin <chris-martin@users.noreply.github.com>
