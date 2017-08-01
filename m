From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs: refactor needless quoting of homepage meta attribute
Date: Tue, 01 Aug 2017 21:00:07 +0000
Message-ID: <27809.c319495353@nixpkgs.nixlore.dev>
In-Reply-To: <27809@nixpkgs.nixlore.dev>
References: <27809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27809#issuecomment-319495353
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin Didn't know about this, I also thought maybe this should get some more eyes before being merged. I don't really mind either way of doing it, as long as it's consistent, and since only 22% were using strings, I thought this would be the better way.

I would totally be willing to undo this PR and change every other occurence of non-quoted URL's to quoted ones.
