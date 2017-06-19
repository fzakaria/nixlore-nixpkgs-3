From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: Enable HSTS when forceSSL is on
Date: Mon, 19 Jun 2017 12:36:52 +0000
Message-ID: <26681.c309426804@nixpkgs.nixlore.dev>
In-Reply-To: <26681@nixpkgs.nixlore.dev>
References: <26681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26681#issuecomment-309426804
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might it be a good idea to rename `forceSSL` to `sslRedirect` or something, to make it less confusing?
