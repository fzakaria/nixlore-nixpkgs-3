From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Sun, 10 Dec 2017 07:14:02 +0000
Message-ID: <26805.c350529912@nixpkgs.nixlore.dev>
In-Reply-To: <26805@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#issuecomment-350529912
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Please fix `ed` (#32489) in one of your PRs that makes `$CC` a cross compiler. (Note that `ed` will not need fixing if `cc` in `$PATH` was a cross compiler, but I don't know what `cc` should be, if anything, during cross compilation.)
