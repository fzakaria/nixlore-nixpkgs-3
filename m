From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Openssl in coreutils makes *sum programs much faster (RFC)
Date: Sun, 29 Jul 2018 00:26:32 +0000
Message-ID: <43983.c408643516@nixpkgs.nixlore.dev>
In-Reply-To: <43983@nixpkgs.nixlore.dev>
References: <43983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43983#issuecomment-408643516
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverted in 0eb13162f1873451a8269e7df1ef0c12c4379b16 since this broke stdenv and as a result, everything. FYI.
