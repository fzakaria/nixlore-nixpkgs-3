From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge LLVM 4.0 Darwin stdenv
Date: Mon, 27 Mar 2017 02:52:52 +0000
Message-ID: <24294.c289341945@nixpkgs.nixlore.dev>
In-Reply-To: <24294@nixpkgs.nixlore.dev>
References: <24294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24294#issuecomment-289341945
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`root` is caused by https://sft.its.cern.ch/jira/browse/ROOT-8728. I don't see a clean/easy fix. Might need to use a different version of LLVM to build it.

Edit: they almost have a working patch in that ticket; very responsive team!
