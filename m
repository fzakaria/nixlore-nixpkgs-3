From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm 3.7
Date: Sun, 13 Sep 2015 14:50:18 +0000
Message-ID: <9815.c139884132@nixpkgs.nixlore.dev>
In-Reply-To: <9815@nixpkgs.nixlore.dev>
References: <9815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9815#issuecomment-139884132
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And I think this PR will cause lots of rebuilds so you need to make it into staging branch not master.

It will be better to leave switching the default `llvmPackages` to a little later (and staging branch).
