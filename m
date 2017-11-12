From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Package hexd and pixd
Date: Sun, 12 Nov 2017 21:38:50 +0000
Message-ID: <31567.c343770164@nixpkgs.nixlore.dev>
In-Reply-To: <31567@nixpkgs.nixlore.dev>
References: <31567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31567#issuecomment-343770164
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is one odd thing here. Your derivation still outputs "/nix/store/...-hexd-2017-11-12". I think that should have been "...hexc-1.0.0", if you updated the version attribute.

The only reason I can think of causing fetchurl to return the old source package is if the basename of the url did not change.
