From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `No module named 'pkg_resources'` when importing Z3
Date: Thu, 12 Sep 2019 18:33:57 +0000
Message-ID: <68606.c530951057@nixpkgs.nixlore.dev>
In-Reply-To: <68606@nixpkgs.nixlore.dev>
References: <68606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68606#issuecomment-530951057
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The expression doesn't use `buildPython*` (possibly needs `format = "other"`).
I'd say that's probably why, it doesn't bring in `wrapPython` etc.
