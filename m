From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: fix libtool issue #18147 by stripping libtool *.la files
Date: Fri, 02 Sep 2016 19:23:22 +0000
Message-ID: <18148.c244465771@nixpkgs.nixlore.dev>
In-Reply-To: <18148@nixpkgs.nixlore.dev>
References: <18148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18148#issuecomment-244465771
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's easy to make it do so, but it seems a bit risky to do it everywhere ATM. Perhaps after resolving all for 16.09...
