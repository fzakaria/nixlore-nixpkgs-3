From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Quite a few packages have unnecessarily large runtime closures due to persisted build config
Date: Fri, 04 Dec 2015 11:23:19 +0000
Message-ID: <5895.c161942006@nixpkgs.nixlore.dev>
In-Reply-To: <5895@nixpkgs.nixlore.dev>
References: <5895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5895#issuecomment-161942006
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For perl-5.22 in particular, I removed the compiler dependency at least https://github.com/NixOS/nixpkgs/issues/10244 (tested on Linux only ATM).
