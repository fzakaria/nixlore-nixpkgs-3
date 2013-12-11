From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make stdenv build on Debian Squeeze
Date: Wed, 11 Dec 2013 15:51:30 +0000
Message-ID: <1354.c30331734@nixpkgs.nixlore.dev>
In-Reply-To: <1354@nixpkgs.nixlore.dev>
References: <1354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1354#issuecomment-30331734
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$SHELL` is a _make_ variable. Passing that setting to configure has no effect on make.
