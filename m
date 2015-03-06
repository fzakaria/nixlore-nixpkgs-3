From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages.lldb is broken in master
Date: Fri, 06 Mar 2015 09:37:41 +0000
Message-ID: <6636.c77531376@nixpkgs.nixlore.dev>
In-Reply-To: <6636@nixpkgs.nixlore.dev>
References: <6636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6636#issuecomment-77531376
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should at least mark the broken packages as broken. Currently we fail on download, which is misleading.
