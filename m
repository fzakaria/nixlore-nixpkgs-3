From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: add support for setupPyGlobalFlags (2)
Date: Sat, 13 Jul 2019 11:59:03 +0000
Message-ID: <64701.c511116542@nixpkgs.nixlore.dev>
In-Reply-To: <64701@nixpkgs.nixlore.dev>
References: <64701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64701#issuecomment-511116542
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say `Options` because otherwise we'll have collisions with `buildFlags` etc from autoconf/make-based builds, and we may want to use both for.... I'm not sure we actually want to :D
