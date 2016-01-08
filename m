From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Quite a few packages have unnecessarily large runtime closures due to persisted build config
Date: Fri, 08 Jan 2016 14:04:49 +0000
Message-ID: <5895.c170011777@nixpkgs.nixlore.dev>
In-Reply-To: <5895@nixpkgs.nixlore.dev>
References: <5895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5895#issuecomment-170011777
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Best do that as conflict resolution after merging to closure-size. According to my tests, both leave references only to libc and binutils, so they likely work the same.
