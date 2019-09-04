From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot update to vault-1.2.2 on OSX
Date: Wed, 04 Sep 2019 23:41:00 +0000
Message-ID: <67995.c528133533@nixpkgs.nixlore.dev>
In-Reply-To: <67995@nixpkgs.nixlore.dev>
References: <67995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67995#issuecomment-528133533
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW vault vendorizes its dependencies, hence it should use `buildGoPackage` instead of `buildGoModule` which is a fixed-output derivation
