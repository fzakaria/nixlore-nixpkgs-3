From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandas: add libcxx dependency on osx
Date: Sun, 20 Sep 2015 15:54:03 +0000
Message-ID: <9862.c141798317@nixpkgs.nixlore.dev>
In-Reply-To: <9862@nixpkgs.nixlore.dev>
References: <9862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9862#issuecomment-141798317
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just patched this not to pass lists to `lib.optional`. Nested input lists don't normally produce an error, but they're not nice.
