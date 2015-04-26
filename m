From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding mwlib
Date: Sun, 26 Apr 2015 20:28:12 +0000
Message-ID: <7579.c96431381@nixpkgs.nixlore.dev>
In-Reply-To: <7579@nixpkgs.nixlore.dev>
References: <7579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7579#issuecomment-96431381
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently some libraries require python 2: mwlib-ext, pyparsing1, qserve, sqlite3dbm. You may want to set `disabled = isPy3k` in their derivations.
