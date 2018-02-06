From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: fix version wildcard
Date: Tue, 06 Feb 2018 04:05:25 +0000
Message-ID: <34577.c363304593@nixpkgs.nixlore.dev>
In-Reply-To: <34577@nixpkgs.nixlore.dev>
References: <34577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34577#issuecomment-363304593
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir Since we're building from source it's definitely possible to fix. It looks like they're using a custom configure script so it could be an issue in that.
