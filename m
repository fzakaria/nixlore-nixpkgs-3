From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sage: add patch to debug transient issue
Date: Thu, 08 Aug 2019 04:31:19 +0000
Message-ID: <65802.c519358646@nixpkgs.nixlore.dev>
In-Reply-To: <65802@nixpkgs.nixlore.dev>
References: <65802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65802#issuecomment-519358646
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So basically overcommit is unlimited and the kernel only stops if the actual physical memory is exhausted. Am I misunderstanding something?

No, I don't think that really means unlimited.

> But the global `CommitLimit` in `/proc/meminfo` only shows 50G, which doesn't seem too unlimited, given 32G physical RAM.
