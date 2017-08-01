From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs: refactor needless quoting of homepage meta attribute
Date: Tue, 01 Aug 2017 21:02:14 +0000
Message-ID: <27809.c319495917@nixpkgs.nixlore.dev>
In-Reply-To: <27809@nixpkgs.nixlore.dev>
References: <27809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27809#issuecomment-319495917
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dunno, I suppose that now we have an RFC process, the right thing to do would be to put it to a vote to eliminate the magic syntax since it doesn't really buy us anything over strings, and complicates the grammar (and human model of syntax) considerably. Then as part of that, we'd mass-rewrite URLs to use quotes and slowly deprecate the syntax over the next few Nix releases. The whole "grassroots" thing I described above was probably not a very effective way of going about it 😄
