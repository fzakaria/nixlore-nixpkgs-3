From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luadbi: 0.7.1 -> 0.7.2
Date: Sun, 09 Jun 2019 04:38:36 +0000
Message-ID: <62298.c500184485@nixpkgs.nixlore.dev>
In-Reply-To: <62298@nixpkgs.nixlore.dev>
References: <62298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62298#issuecomment-500184485
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi could you try my linked PR instead please ?
It seems like prosody starts fine with it which is strange since the new packages doesn't contain any of the previous `buildInputs = [ mysql.client mysql.connector-c postgresql sqlite ];`.
I wish you could help me check/explain how to properly test it. Ty
