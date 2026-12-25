From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: fix build
Date: Fri, 25 Dec 2026 12:18:58 +0000
Message-ID: <607184.r6507493982@nixpkgs.nixlore.dev>
In-Reply-To: <607184@nixpkgs.nixlore.dev>
References: <607184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607184#pullrequestreview-6507493982
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you!

I'd just run into that build failure myself, and this patch fixes it for me too.

It looks like the next anki release is going to formally switch over to meteorjson, so we can drop orjson too when we update anki the next time https://github.com/ankitects/anki/pull/6119

Reviewed-by: euank <euank@users.noreply.github.com>
