From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musl: add patch for CVE-2026-107891 & OVE-20261229-0001
Date: Fri, 01 Jan 2027 16:52:17 +0000
Message-ID: <609704.c8286028253@nixpkgs.nixlore.dev>
In-Reply-To: <609704@nixpkgs.nixlore.dev>
References: <609704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609704#issuecomment-8286028253
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes.  The `rebuild-nixos-tests` label signifies that those thousands of tests will get rebuilt by merging such a change.  That's quite a lot of work, which is why we do the rebuild together with updating kernels (which also suffer from the same problem).  This aggregation happens in the `staging-nixos` branch.
