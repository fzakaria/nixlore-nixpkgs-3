From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] glibc: 2.27 -> 2.30 WIP
Date: Sun, 18 Aug 2019 19:31:28 +0000
Message-ID: <66528.c522348684@nixpkgs.nixlore.dev>
In-Reply-To: <66528@nixpkgs.nixlore.dev>
References: <66528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66528#issuecomment-522348684
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I focused on the IDN stuff today and came with a set of hacks that seems to work just fine: 9cd4b636.  I'm not so sure of that, so I didn't push it into this PR (yet).

After we get a bit more resolution about what to do, I can create a Hydra jobset.  As it is now, I think glibc-2.29 for NixOS 19.09 sounds realistic as well to me (/cc managers: @lheckemann, @disassembler), but we can still just wait until after the fork and go straight for 2.30.
