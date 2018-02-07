From: "siers" <siers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: buildImage contents recursively copies tzdata because of a rel. symlink `posix -> .`
Date: Wed, 07 Feb 2018 14:56:06 +0000
Message-ID: <30432.c363794041@nixpkgs.nixlore.dev>
In-Reply-To: <30432@nixpkgs.nixlore.dev>
References: <30432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30432#issuecomment-363794041
X-GitHub-Login: siers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rejoice, fellow programmers,

For this seems to be fixed on master via https://github.com/NixOS/nixpkgs/commit/9d2bd32b7970fceafd2b20cb97f676932a89c54a: _tzdata: avoid symlink loop "./posix" -> ".."_.
