From: "thelolcoder2007" <thelolcoder2007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zabbix60.*: Add `lib.warn`
Date: Mon, 23 Nov 2026 19:10:25 +0000
Message-ID: <591252.c7111198216@nixpkgs.nixlore.dev>
In-Reply-To: <591252@nixpkgs.nixlore.dev>
References: <591252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591252#issuecomment-7111198216
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261123191025.b8WZu4snU-2PCfGyDm3rXDCfeT9qOxPdv28-0l9am_U@z>

I want to drop 6.0 for 26.11, but I feel like we should have a `lib.warn` for the people running unstable, because it is technically not EOL yet. What should I do? Throw an error while Zabbix 6.0 is not yet EOL (I feel you should support it, at least on unstable, until it does not have upstream support anymore), or have a `lib.warn` which becomes a `throw` after February? Can we differ this between 26.11 and master without much hassle?
