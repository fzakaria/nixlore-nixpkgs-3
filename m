From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathematica: 11.3 -> 12.0
Date: Mon, 24 Jun 2019 14:32:21 +0000
Message-ID: <63620.c505036219@nixpkgs.nixlore.dev>
In-Reply-To: <63620@nixpkgs.nixlore.dev>
References: <63620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63620#issuecomment-505036219
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually we need to drop 11.3 at least for english because it's impossible to select it after this change. This is because the only configurable setting is `lang` and it picks first match which is now 12.0. It would be nice if somebody could update the hash for Japanese version too.
