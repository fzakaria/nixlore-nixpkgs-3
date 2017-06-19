From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspellWithDicts: create derivation with aspell and selected dictionaries
Date: Mon, 19 Jun 2017 07:42:23 +0000
Message-ID: <26622.c309363171@nixpkgs.nixlore.dev>
In-Reply-To: <26622@nixpkgs.nixlore.dev>
References: <26622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26622#issuecomment-309363171
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit. Maybe i am a bit confused: probably it is not hunspell that does not work, but its dictionaries are not seen by different applications, like Evolution or gEdit.

Applications typically need to be compiled with support and they may assume/hardcode a path where the dictionaries could be. See https://github.com/NixOS/nixpkgs/issues/26654.
