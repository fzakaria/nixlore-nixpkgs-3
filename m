From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gqrx: 2.5.3 -> 2.6.1
Date: Sat, 10 Jun 2017 17:04:50 +0000
Message-ID: <24577.c307577800@nixpkgs.nixlore.dev>
In-Reply-To: <24577@nixpkgs.nixlore.dev>
References: <24577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24577#issuecomment-307577800
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to say that I tested _my_ branch: https://github.com/bjornfor/nixpkgs/tree/gqrx

I tried building with cmake instead of qmake. Then I got a _build time_ error because of missing svg support. At least it's better than getting the error at runtime :-)
