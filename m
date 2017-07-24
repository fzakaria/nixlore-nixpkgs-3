From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/setup.sh: undo `local -n` change
Date: Mon, 24 Jul 2017 17:34:40 +0000
Message-ID: <27618.c317497145@nixpkgs.nixlore.dev>
In-Reply-To: <27618@nixpkgs.nixlore.dev>
References: <27618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27618#issuecomment-317497145
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin Yeah, since this is straight-to-master, it makes complete sense to be conservative. In my earlier reversion PR for `printLines`, I could have also changed things for style (make a `printWords`), but chose not to.
