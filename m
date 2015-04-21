From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Atari800: no more ROM install
Date: Tue, 21 Apr 2015 01:39:44 +0000
Message-ID: <7437.c94608224@nixpkgs.nixlore.dev>
In-Reply-To: <7437@nixpkgs.nixlore.dev>
References: <7437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7437#issuecomment-94608224
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(The Travis failure is due to `ide.o` being omitted from the final link step. It's weird, and I can't reproduce it anywhere, but it's nothing to do with this commit.)

Tested & merged. Thanks!
