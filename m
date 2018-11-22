From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: fix `cryptodev` fallout
Date: Thu, 22 Nov 2018 09:47:35 +0000
Message-ID: <50558.c440972517@nixpkgs.nixlore.dev>
In-Reply-To: <50558@nixpkgs.nixlore.dev>
References: <50558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50558#issuecomment-440972517
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This marked as broken for our current kernel, which is newer then 4.13. Maybe this should use an older version?

Done. I just hit the fact that `onlyHeaders` option has gone missing in the referenced commit while doing unrelated changes, I have not tested the package itself (and I have no idea how I would go about doing that).
