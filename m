From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspellWithDicts: create derivation with aspell and selected dictionaries
Date: Fri, 16 Jun 2017 15:39:47 +0000
Message-ID: <26622.c309059913@nixpkgs.nixlore.dev>
In-Reply-To: <26622@nixpkgs.nixlore.dev>
References: <26622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26622#issuecomment-309059913
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a remark about hunspell.  I didn't manage to make hunspell work even using `hunspellWithDicts`.  Only US English works, and it does so without any special configuration. For some reason, Hebrew shows up in menus without having been (explicitly) installed.

*Edit.*  Maybe i am a bit confused: probably it is not hunspell that does not work, but its dictionaries are not seen by different applications, like Evolution or gEdit.
