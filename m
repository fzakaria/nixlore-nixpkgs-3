From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quicksynergy: init at 0.9.0
Date: Tue, 12 Jan 2016 11:04:42 +0000
Message-ID: <12325.c170877260@nixpkgs.nixlore.dev>
In-Reply-To: <12325@nixpkgs.nixlore.dev>
References: <12325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12325#issuecomment-170877260
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- 1: you can't have multiple bindings of the same name within the same attribute map (for example), but there is the usual concept of inner-scope bindings shadowing outer-scope bindings.
- 2: maybe nothing better than `builtins.unsafeGetAttrPos`.
