From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eduke32.nix: disable libpng
Date: Sun, 07 Dec 2014 21:57:08 +0000
Message-ID: <5253.c65957212@nixpkgs.nixlore.dev>
In-Reply-To: <5253@nixpkgs.nixlore.dev>
References: <5253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5253#issuecomment-65957212
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libpng isn't even in an input to the expression. Have you tried adding/fixing the build with PNG support?
