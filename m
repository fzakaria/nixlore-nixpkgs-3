From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Sat, 13 Oct 2018 17:47:31 +0000
Message-ID: <43133.c429561418@nixpkgs.nixlore.dev>
In-Reply-To: <43133@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#issuecomment-429561418
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a reported build failure for the plugins [oauth](https://gitlab.com/accounts-sso/gsignond-plugin-oa/issues/8) and [sasl](https://gitlab.com/accounts-sso/gsignond-plugin-sasl/issues/1) that i can reproduce with the gnome-3-30 branch.

Edit:

Opened https://gitlab.com/accounts-sso/gsignond-plugin-oa/merge_requests/12 and https://gitlab.com/accounts-sso/gsignond-plugin-sasl/merge_requests/6 to fix failure.
